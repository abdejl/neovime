require "nvchad.options"
if vim.g.neovide then
  -- 42 iMacs have high res screens, so h13 or h14 is usually best
  vim.o.guifont = "JetBrainsMono Nerd Font:h14"
  
  -- Transparency
  vim.g.neovide_transparency = 1.0
  vim.g.neovide_window_blurred = true
  
  -- Speed
  vim.g.neovide_cursor_animation_length = 0.05
  vim.g.neovide_cursor_trail_size = 0.4
end
-- add yours here!

-- local o = vim.o
-- o.cursorlineopt ='both' -- to enable cursorline!

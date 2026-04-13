-- FORCE PATH setup for 42 School
local mason_bin = vim.fn.stdpath("data") .. "/mason/bin"
vim.env.PATH = mason_bin .. ":" .. vim.env.PATH

-- Load NvChad
vim.g.base46_cache = vim.fn.stdpath "data" .. "/nvchad/base46/"
vim.g.mapleader = " "

-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath "data" .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  local repo = "https://github.com/folke/lazy.nvim.git"
  vim.fn.system { "git", "clone", "--filter=blob:none", repo, "--branch=stable", lazypath }
end
vim.opt.rtp:prepend(lazypath)

local lazy_config = require "configs.lazy"
require("lazy").setup({
  {
    "NvChad/NvChad",
    lazy = false,
    branch = "v2.5",
    import = "nvchad.plugins",
  },
  { import = "plugins" },
}, lazy_config)

-- Load theme and basic settings
require "nvchad.options"
require "nvchad.autocmds"

-- Schedule the mappings to load
vim.schedule(function()
  require "mappings"
end)
-- INDENTATION SETTINGS
vim.opt.smartindent = true -- Smart auto-indenting for new lines
vim.opt.cindent = true     -- Native C/C++ indentation logic

-- Optional: 42 School indentation style (Tabs = 4 spaces)
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4

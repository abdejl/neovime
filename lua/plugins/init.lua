return {
  {
    "stevearc/conform.nvim",
    -- event = 'BufWritePre', -- uncomment for format on save
    opts = require "configs.conform",
  },

  {
    "neovim/nvim-lspconfig",
    config = function()
      require("nvchad.configs.lspconfig").defaults() -- Added this line to prevent bugs
      require "configs.lspconfig"
    end,
  },

  -- 1. This is the NEW block that closes the explorer automatically
  {
    "nvim-tree/nvim-tree.lua",
    opts = {
      actions = {
        open_file = {
          quit_on_open = true, -- Closes tree when you pick a file
        },
      },
    },
  },

  -- 2. I uncommented this and added "cpp" so your code has colors
  {
  	"nvim-treesitter/nvim-treesitter",
  	opts = {
  		ensure_installed = {
  			"vim", "lua", "vimdoc", "html", "css", "cpp", "c"
  		},
      indent = {
        enable = true,
      },
  	},
  },
}

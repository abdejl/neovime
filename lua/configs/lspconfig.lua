local lspconfig = require "lspconfig"
local on_attach = require("nvchad.configs.lspconfig").on_attach
local on_init = require("nvchad.configs.lspconfig").on_init
local capabilities = require("nvchad.configs.lspconfig").capabilities

-- DIRECT SETUP for Clangd (C++)
lspconfig.clangd.setup {
  on_attach = on_attach,
  on_init = on_init,
  capabilities = capabilities,
  cmd = {
    -- 1. The Clangd command
    vim.fn.stdpath("data") .. "/mason/bin/clangd",
    
    -- 2. Standard flags
    "--background-index",
    "--clang-tidy",
    
    -- 3. THE FIX: Tell clangd to ask the system where standard headers are
    "--query-driver=/usr/bin/c++,/usr/bin/g++,/usr/bin/*gcc*",
  },
  filetypes = { "c", "cpp", "objc", "objcpp" },
  root_dir = lspconfig.util.root_pattern("Makefile", ".git", "compile_flags.txt"),
}

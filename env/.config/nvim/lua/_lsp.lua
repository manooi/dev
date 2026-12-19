require("mason").setup()
require("mason-lspconfig").setup({
    ensure_installed = { "tailwindcss", "ts_ls", "yamlls", "html", "jsonls", "cssls", "clangd", "marksman"},
})


vim.lsp.config("ts_ls", {
  on_attach = function(client, bufnr)
    client.server_capabilities.documentFormattingProvider = false
  end,
  filetypes = { "javascript", "javascriptreact", "typescript", "typescriptreact" },
  capabilities = require('cmp_nvim_lsp').default_capabilities()
})

vim.lsp.config("tailwindcss", {
  filetypes = {
    "html",
    "css",
    "scss",
    "javascript",
    "javascriptreact",
    "typescript",
    "typescriptreact",
    "svelte",
    "vue",
  },
  capabilities = require('cmp_nvim_lsp').default_capabilities()
})

vim.lsp.config("cssls", {
  filetypes = { "css", "scss", "sass" },
  capabilities = require("cmp_nvim_lsp").default_capabilities()
})

vim.lsp.config("html", {
  filetypes = { "html"},
  capabilities = require("cmp_nvim_lsp").default_capabilities()
})

vim.lsp.config("jsonls", {
  filetypes = { "json"},
  capabilities = require("cmp_nvim_lsp").default_capabilities()
})

vim.lsp.config("yamlls", {
  filetypes = { "yaml", "yml"},
  capabilities = require("cmp_nvim_lsp").default_capabilities()
})

vim.lsp.config("clangd", {
  filetypes = { "c" },
  capabilities = require("cmp_nvim_lsp").default_capabilities()
})


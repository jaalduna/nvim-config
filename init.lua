-- bootstrap lazy.nvim, LazyVim and your plugins

require("config.lazy")

vim.cmd.colorscheme("catppuccin")

require("cmp").setup({
  sources = {
    { name = "copilot" },
    { name = "nvim_lsp" },
    { name = "buffer" },
    { name = "path" },
  },
})
require("lspconfig").volar.setup({
  filetypes = { "typescript", "javascript", "javascriptreact", "typescriptreact", "vue" },
})

require("lspconfig").tsserver.setup({
  filetypes = { "typescript", "javascript", "javascriptreact", "typescriptreact" }, -- no "vue"
})

require("config.dap_config")

-- bootstrap lazy.nvim, LazyVim and your plugins

require("config.lazy")

-- vim.cmd.colorscheme("catppuccin")

vim.api.nvim_set_keymap("n", "<leader>1", ":ToggleTerm 1<CR>", { noremap = true, silent = true })
vim.api.nvim_set_keymap("n", "<leader>2", ":ToggleTerm 2<CR>", { noremap = true, silent = true })

vim.api.nvim_set_keymap("t", "<leader>1", "<C-\\><C-n>:ToggleTerm1<CR>", { noremap = true, silent = true })
vim.api.nvim_set_keymap("t", "<leader>2", "<C-\\><C-n>:ToggleTerm2<CR>", { noremap = true, silent = true })

-- dap.defaults.timeout = 5000 -- Set timeout to 5000ms (5 seconds)

-- require("cmp").setup({
--   sources = {
--     { name = "copilot" },
--     { name = "nvim_lsp" },
--     { name = "buffer" },
--     { name = "path" },
--   },
-- })
--
--
require("lspconfig").volar.setup({
  filetypes = { "typescript", "javascript", "javascriptreact", "typescriptreact", "vue" },
})

require("lspconfig").tsserver.setup({
  filetypes = { "typescript", "javascript", "javascriptreact", "typescriptreact" }, -- no "vue"
})

local dap = require("dap")
for _, adapterType in ipairs({ "node", "chrome", "msedge" }) do
  local pwaType = "pwa-" .. adapterType

  dap.adapters[pwaType] = {
    type = "server",
    host = "localhost",
    port = "${port}",
    executable = {
      command = "node",
      args = {
        vim.fn.stdpath("data") .. "/mason/packages/js-debug-adapter/js-debug/src/dapDebugServer.js",
        "${port}",
      },
    },
  }

  -- this allow us to handle launch.json configurations
  -- which specify type as "node" or "chrome" or "msedge"
  dap.adapters[adapterType] = function(cb, config)
    local nativeAdapter = dap.adapters[pwaType]

    config.type = pwaType

    if type(nativeAdapter) == "function" then
      nativeAdapter(cb, config)
    else
      cb(nativeAdapter)
    end
  end
end

local enter_launch_url = function()
  local co = coroutine.running()
  return coroutine.create(function()
    vim.ui.input({ prompt = "Enter URL: ", default = "http://localhost:8080" }, function(url)
      if url == nil or url == "" then
        return
      else
        coroutine.resume(co, url)
      end
    end)
  end)
end

for _, language in ipairs({ "typescript", "javascript", "typescriptreact", "javascriptreact", "vue" }) do
  dap.configurations[language] = {
    {
      type = "pwa-node",
      request = "launch",
      name = "Launch file using Node.js (nvim-dap)",
      program = "${file}",
      cwd = "${workspaceFolder}",
    },
    {
      type = "pwa-node",
      request = "attach",
      name = "Attach to process using Node.js (nvim-dap)",
      processId = require("dap.utils").pick_process,
      cwd = "${workspaceFolder}",
    },
    -- requires ts-node to be installed globally or locally
    {
      type = "pwa-node",
      request = "launch",
      name = "Launch file using Node.js with ts-node/register (nvim-dap)",
      program = "${file}",
      cwd = "${workspaceFolder}",
      runtimeArgs = { "-r", "ts-node/register" },
    },
    {
      type = "pwa-chrome",
      request = "launch",
      name = "Launch Chrome (nvim-dap)",
      url = enter_launch_url,
      webRoot = "${workspaceFolder}",
      sourceMaps = true,
    },
    {
      type = "pwa-msedge",
      request = "launch",
      name = "Launch Edge (nvim-dap)",
      url = enter_launch_url,
      webRoot = "${workspaceFolder}",
      sourceMaps = true,
    },
  }
end

dap.configurations.cs = {
  {
    type = "coreclr",
    name = "Launch - coreclr (nvim-dap)",
    request = "launch",
    program = function()
      if vim.fn.confirm("Rebuild first?", "&yes\n&no", 2) == 1 then
        dotnet_build_project()
      end

      return dotnet_get_dll_path()
    end,
  },
}

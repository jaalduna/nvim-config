return {
  "akinsho/toggleterm.nvim",
  version = "*",
  opts = {
    size = 20, -- Default terminal size
    open_mapping = [[<C-\>]], -- Keybinding to toggle the terminal
    hide_numbers = true, -- Hide line numbers in the terminal
    shade_filetypes = {},
    shade_terminals = true,
    shading_factor = 2, -- Terminal shading factor
    start_in_insert = true, -- Start terminal in insert mode
    insert_mappings = true, -- Allow mappings in insert mode
    terminal_mappings = true, -- Allow mappings in terminal mode
    persist_size = true, -- Remember terminal size
    direction = "float", -- Terminal direction ('horizontal', 'vertical', 'tab', 'float')
    float_opts = {
      border = "curved", -- Border style for floating terminal
      winblend = 30,
    },
  },
}

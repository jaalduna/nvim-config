return {
  "catppuccin/nvim",
  name = "catppuccin",
  priority = 2000,
  config = function()
    require("catppuccin").setup()
  end,
  opts = function(_, opts)
    local module = require("catppuccin.groups.integrations.bufferline")
    if module then
      module.get = module.get_theme
    end
    return opts
  end,
}

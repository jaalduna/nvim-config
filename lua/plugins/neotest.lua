return {
  "nvim-neotest/neotest",
  dependencies = {
    "nvim-neotest/neotest-python",
    "nvim-neotest/nvim-nio",
  },
  opts = {
    adapters = {
      ["neotest-python"] = {
        -- Here you can specify the settings for the adapter, i.e.
        runner = "pytest",
        python = "./env/bin/python",
        is_test_file = function(file_path)
          if string.match(file_path, "env") then
            return false
          end
          return string.match(file_path, "tests") ~= nil
        end,
      },
    },
  },
}

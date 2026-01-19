return {
  "greggh/claude-code.nvim",
  dependencies = {
    "nvim-lua/plenary.nvim",
  },
  config = function()
    require("claude-code").setup({
      window = {
        split_ratio = 0.3,
        position = "vertical botright",
      },
      git = {
        use_git_root = true,
      },
    })
  end,
}

return {
  {
    "folke/snacks.nvim",
    keys = {
      { "<leader>.", false },
      { "<leader>e", false },
      { "<leader>fe", false },
      { "<leader>E", false },
      { "<leader>fE", false },
    },
    opts = {
      explorer = {
        enabled = false,
      },
      indent = {
        enabled = false,
        scope = { enabled = false },
      },
      picker = {
        layout = {
          preset = "vscode",
        },
      },
    },
  },
}

return {
  {
    "stevearc/oil.nvim",
    enabled = false,
    -- Optional dependencies
    dependencies = { { "nvim-mini/mini.icons", opts = {} } },
    keys = {
      {
        "<leader>e",
        function()
          require("oil").open(vim.fn.expand("%:p:h"))
        end,
        desc = "Open Oil File Explorer",
      },
    },
    lazy = false,
    config = function()
      require("oil").setup({
        columns = {
          "icon",
          "permissions",
          "size",
          "mtime",
        },
        watch_file_changes = true,
        use_default_keymaps = false,
        keymaps = {
          ["g?"] = { "actions.show_help", mode = "n" },
          ["l"] = "actions.select",
          ["<C-v>"] = { "actions.select", opts = { vertical = true } },
          ["<S-v>"] = { "actions.select", opts = { horizontal = true } },
          ["<C-t>"] = { "actions.select", opts = { tab = true } },
          ["<C-p>"] = "actions.preview",
          ["q"] = { "actions.close", mode = "n" },
          ["<C-l>"] = "actions.refresh",
          ["h"] = { "actions.parent", mode = "n" },
          ["_"] = { "actions.open_cwd", mode = "n" },
          ["cd"] = { "actions.cd", mode = "n" },
          ["g~"] = { "actions.cd", opts = { scope = "tab" }, mode = "n" },
          ["gs"] = { "actions.change_sort", mode = "n" },
          ["gx"] = "actions.open_external",
          ["g."] = { "actions.toggle_hidden", mode = "n" },
          ["g\\"] = { "actions.toggle_trash", mode = "n" },
        },
        view_options = {
          show_hidden = true,
        },
        win_options = {
          signcolumn = "yes:2",
        },
      })
    end,
  },
  {
    "benomahony/oil-git.nvim",
    dependencies = { "stevearc/oil.nvim" },
    -- No opts or config needed! Works automatically
  },
}

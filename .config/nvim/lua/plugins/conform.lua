return {
  {
    "stevearc/conform.nvim",
    opts = function(_, opts)
      if vim.fn.executable("fish_indent") == 0 then
        opts.formatters_by_ft = opts.formatters_by_ft or {}
        opts.formatters_by_ft.fish = {}
      end
    end,
  },
}

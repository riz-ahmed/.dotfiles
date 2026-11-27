return {
  "OXY2DEV/markview.nvim",
  lazy = false,
  opts = {
    preview = {
      -- markdown-plus.nvim already handles markdown buffer UX here.
      -- Keeping markview off markdown avoids overlapping list-item rendering.
      filetypes = { "quarto", "rmd", "typst", "asciidoc" },
    },
  },

  -- Completion for `blink.cmp`
  -- dependencies = { "saghen/blink.cmp" },
}

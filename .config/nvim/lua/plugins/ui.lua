return {
  {
    "snacks.nvim",
    opts = {
      scroll = { enabled = false },
    },
  },
  {
    -- blazing fast statusline for neovim
    "sontungexpt/witch-line",
    dependencies = {
      "nvim-tree/nvim-web-devicons",
    },
    lazy = false, -- Almost component is lazy load by default. So you can set lazy to false
    opts = {
      abstracts = {
        {
          id = "codex.status",
          padding = { left = 1, right = 1 },
          hidden = function()
            local ok, codex = pcall(require, "codex")
            if not ok or type(codex.status) ~= "function" then
              return true
            end
            local ok_status, status = pcall(codex.status)
            return (not ok_status) or status == nil or status == ""
          end,
          update = function()
            local ok, codex = pcall(require, "codex")
            if not ok or type(codex.status) ~= "function" then
              return ""
            end
            local ok_status, status = pcall(codex.status)
            if not ok_status or status == nil then
              return ""
            end
            return status
          end,
        },
      },
      statusline = {
        global = {
          "mode",
          "file.name",
          "%=",
          "git.branch",
          "diagnostic.error",
          "diagnostic.warn",
          "lsp.clients",
          "codex.status",
          "cursor.pos",
        },
      },
    },
  },
  {
    "saghen/blink.indent",
    --- @module 'blink.indent'
    --- @type blink.indent.Config
    -- opts = {},
  },
}

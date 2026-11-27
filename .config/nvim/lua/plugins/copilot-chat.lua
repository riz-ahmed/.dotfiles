return {
  {
    "CopilotC-Nvim/CopilotChat.nvim",
    build = "make tiktoken",
    opts = {
      window = {
        layout = "float", -- 'vertical', 'horizontal', 'float'
        width = 0.8, -- 50% of screen width
        height = 0.8, -- 50% of screen width
        auto_insert_mode = false, -- Enter insert mode when opening
        zindex = 1, -- Ensure window stays on bottom
      },
    },
  },
}

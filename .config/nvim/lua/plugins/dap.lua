return {
  {
    "mfussenegger/nvim-dap",
    config = function()
      -- Load launch.json after DAP is initialized

      local dap = require("dap")
      local mason_path = vim.fn.stdpath("data") .. "/mason"

      -- Register codelldb adapter (mason)
      dap.adapters.codelldb = {
        type = "server",
        port = "${port}",
        executable = {
          command = mason_path .. "/bin/codelldb",
          args = {
            "--port",
            "${port}",
            "--liblldb",
            mason_path .. "/packages/codelldb/extension/lldb/lib/liblldb.dylib",
          },
        },
      }

      -- Basic codelldb launch configs
      dap.configurations.c = {
        {
          name = "LLDB: Launch",
          type = "codelldb",
          request = "launch",
          program = function()
            return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
          end,
          cwd = "${workspaceFolder}",
          stopOnEntry = false,
          args = {},
          console = "integratedTerminal",
        },
      }
      dap.configurations.cpp = dap.configurations.c
      dap.configurations.rust = dap.configurations.c
      -- Register cppdbg adapter
      dap.adapters.cppdbg = {
        id = "cppdbg",
        type = "executable",
        command = vim.fn.stdpath("data") .. "/mason/bin/OpenDebugAD7", -- Update this path
        pid = require("dap.utils").pick_process,
        request = "attach",
        args = {},
        options = {
          detached = false,
        },
      }

      -- Setup vscode extension with json decoder
      local vscode = require("dap.ext.vscode")
      local json = require("plenary.json")
      vscode.json_decode = function(str)
        return vim.json.decode(json.json_strip_comments(str))
      end
    end,
  },
}

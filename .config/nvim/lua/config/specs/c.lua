-- C: отладка через DAP. Адаптер не нужен: gdb 14+ сам говорит на DAP
-- (`gdb -i dap`), gdb ставит Home Manager (home/dev.nix в nix-репо).
-- nvim-dap-view вместо nvim-dap-ui: одно окно с вкладками вместо шести панелей.
return {
  {
    "mfussenegger/nvim-dap",
    dependencies = { "igorlfs/nvim-dap-view" },
    config = function()
      local dap = require("dap")

      dap.adapters.gdb = {
        type = "executable",
        command = "gdb",
        args = { "--interpreter=dap", "--eval-command", "set print pretty on" },
      }

      dap.configurations.c = {
        {
          name = "Запустить программу",
          type = "gdb",
          request = "launch",
          program = function()
            return vim.fn.input("Программа: ", vim.fn.getcwd() .. "/", "file")
          end,
          args = function()
            return vim.split(vim.fn.input("Аргументы: "), " ", { trimempty = true })
          end,
          cwd = "${workspaceFolder}",
          stopAtBeginningOfMainSubprogram = true,
        },
      }

      -- окно dap-view открывается само на старте сессии и закрывается в конце
      local dv = require("dap-view")
      dap.listeners.before.launch["dap-view-config"] = function() dv.open() end
      dap.listeners.before.event_terminated["dap-view-config"] = function() dv.close() end
      dap.listeners.before.event_exited["dap-view-config"] = function() dv.close() end
    end,
    -- Как и всё остальное: через <leader>, без F-клавиш
    keys = {
      { "<leader>dc", function() require("dap").continue() end, desc = "Start / continue" },
      { "<leader>db", function() require("dap").toggle_breakpoint() end, desc = "Toggle breakpoint" },
      {
        "<leader>dB",
        function() require("dap").set_breakpoint(vim.fn.input("Условие: ")) end,
        desc = "Conditional breakpoint",
      },
      { "<leader>dn", function() require("dap").step_over() end, desc = "Step over" },
      { "<leader>di", function() require("dap").step_into() end, desc = "Step into" },
      { "<leader>do", function() require("dap").step_out() end, desc = "Step out" },
      { "<leader>dC", function() require("dap").run_to_cursor() end, desc = "Run to cursor" },
      { "<leader>dt", function() require("dap").terminate() end, desc = "Terminate" },
      { "<leader>dv", "<cmd>DapViewToggle<cr>", desc = "Toggle dap-view" },
      { "<leader>dw", "<cmd>DapViewWatch<cr>", mode = { "n", "v" }, desc = "Watch expression" },
    },
  },
}

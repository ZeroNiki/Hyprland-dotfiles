-- Интерфейс и диагностика. Цветовая тема (everforest) — в config/plugins.lua.
return {
  -- Направляющие отступов + подсветка текущего scope
  {
    "lukas-reineke/indent-blankline.nvim",
    main = "ibl",
    event = { "BufReadPost", "BufNewFile" },
    opts = {
      indent = { char = "│" },
      scope = { show_start = false, show_end = false },
      exclude = {
        filetypes = { "alpha", "neo-tree", "lazy", "mason", "Trouble", "toggleterm", "help" },
      },
    },
  },

  -- Прогресс LSP в углу экрана (индексация clangd, pyright и т.д.)
  {
    "j-hui/fidget.nvim",
    event = "LspAttach",
    opts = {},
  },

  -- Липкий заголовок функции/класса вверху окна
  {
    "nvim-treesitter/nvim-treesitter-context",
    event = { "BufReadPost", "BufNewFile" },
    opts = { max_lines = 3, trim_scope = "outer" },
  },

  -- Список диагностик / TODO / quickfix в нижней панели
  {
    "folke/trouble.nvim",
    cmd = "Trouble",
    opts = {},
    keys = {
      { "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>", desc = "Diagnostics (project)" },
      { "<leader>xb", "<cmd>Trouble diagnostics toggle filter.buf=0<cr>", desc = "Diagnostics (buffer)" },
      { "<leader>xs", "<cmd>Trouble symbols toggle focus=false<cr>", desc = "Symbols" },
      { "<leader>xt", "<cmd>Trouble todo toggle<cr>", desc = "TODO list" },
      { "<leader>xq", "<cmd>Trouble qflist toggle<cr>", desc = "Quickfix list" },
    },
  },
}

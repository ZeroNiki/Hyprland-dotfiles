-- Редактирование и навигация.
-- Для Sofle: всё через <leader> (Space под большим пальцем), без F-клавиш
-- и без аккордов с несколькими модификаторами.
return {
  -- Автоопределение отступов по файлу (2 пробела в yaml/terraform, 4 в python и т.д.)
  { "tpope/vim-sleuth" },

  -- Улучшенные text objects: a( i" af ia (аргумент) aq (любые кавычки) и т.д.
  {
    "echasnovski/mini.ai",
    version = false,
    event = "VeryLazy",
    opts = {},
  },

  -- Harpoon 2: быстрые переходы между 3-4 основными файлами
  {
    "ThePrimeagen/harpoon",
    branch = "harpoon2",
    dependencies = { "nvim-lua/plenary.nvim" },
    config = function()
      require("harpoon"):setup({
        settings = { save_on_toggle = true, sync_on_ui_close = true },
      })
    end,
    keys = {
      { "<leader>a", function() require("harpoon"):list():add() end, desc = "Harpoon: add file" },
      {
        "<leader>m",
        function()
          local harpoon = require("harpoon")
          harpoon.ui:toggle_quick_menu(harpoon:list())
        end,
        desc = "Harpoon: menu",
      },
      { "<leader>1", function() require("harpoon"):list():select(1) end, desc = "Harpoon: file 1" },
      { "<leader>2", function() require("harpoon"):list():select(2) end, desc = "Harpoon: file 2" },
      { "<leader>3", function() require("harpoon"):list():select(3) end, desc = "Harpoon: file 3" },
      { "<leader>4", function() require("harpoon"):list():select(4) end, desc = "Harpoon: file 4" },
    },
  },

  -- Поиск и замена по всему проекту (нужен ripgrep)
  {
    "MagicDuck/grug-far.nvim",
    cmd = "GrugFar",
    opts = {},
    keys = {
      {
        "<leader>sr",
        function() require("grug-far").open({ transient = true }) end,
        mode = { "n", "v" },
        desc = "Search & Replace (grug-far)",
      },
    },
  },
}

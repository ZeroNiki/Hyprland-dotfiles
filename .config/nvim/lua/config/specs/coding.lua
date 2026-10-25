-- Код: автодополнение, LSP, инструменты, расширения Telescope.
-- Записи для уже существующих плагинов (LuaSnip, nvim-cmp, telescope) только
-- ДОБАВЛЯЮТ зависимости: lazy.nvim сливает такие спеки с основными.
return {
  -- Lua LSP знает про API Neovim (vim.*, vim.uv) — удобно при правке этого конфига
  {
    "folke/lazydev.nvim",
    ft = "lua",
    opts = {
      library = {
        { path = "${3rd}/luv/library", words = { "vim%.uv" } },
      },
    },
  },

  -- Готовые сниппеты для LuaSnip
  { "L3MON4D3/LuaSnip", dependencies = { "rafamadriz/friendly-snippets" } },

  -- Иконки типов в меню автодополнения
  { "hrsh7th/nvim-cmp", dependencies = { "onsails/lspkind.nvim" } },

  -- Форматтеры для conform (stylua, isort, black, prettier, shfmt, codespell,
  -- clang-format) на NixOS ставит Home Manager: бинарники mason там часто не
  -- запускаются (динамическая линковка). Список пуст, плагин оставлен для
  -- ручной установки через :Mason, если что-то понадобится сверх этого.
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    dependencies = { "williamboman/mason.nvim" },
    opts = {
      ensure_installed = {},
    },
  },

  -- Telescope: быстрый fzf-сортировщик и vim.ui.select через Telescope
  {
    "nvim-telescope/telescope.nvim",
    dependencies = {
      {
        "nvim-telescope/telescope-fzf-native.nvim",
        build = "make", -- нужен make и компилятор
        cond = function() return vim.fn.executable("make") == 1 end,
      },
      "nvim-telescope/telescope-ui-select.nvim",
    },
  },
}

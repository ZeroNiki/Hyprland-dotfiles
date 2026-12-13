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

  -- Форматтеры для conform (stylua, ruff, nixfmt, prettier, shfmt, codespell,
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

  -- Линтеры без LSP-сервера, их ошибки попадают в обычную диагностику.
  -- hadolint ставит Home Manager (home/dev.nix в nix-репо)
  {
    "mfussenegger/nvim-lint",
    -- по ft, а не по BufReadPost: на BufReadPost filetype ещё пустой
    ft = { "dockerfile" },
    config = function()
      local lint = require("lint")
      lint.linters_by_ft = {
        dockerfile = { "hadolint" },
      }
      vim.api.nvim_create_autocmd({ "BufReadPost", "BufWritePost", "InsertLeave" }, {
        group = vim.api.nvim_create_augroup("nvim_lint", { clear = true }),
        -- ignore_errors: без бинарника в PATH молчим, а не ругаемся на каждый буфер
        callback = function() lint.try_lint(nil, { ignore_errors = true }) end,
      })
      -- буфер, на котором плагин загрузился, autocmd выше уже пропустил
      lint.try_lint(nil, { ignore_errors = true })
    end,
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

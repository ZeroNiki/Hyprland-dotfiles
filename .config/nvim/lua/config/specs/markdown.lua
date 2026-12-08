-- Markdown для чтения: render-markdown рисует заголовки, таблицы, списки и
-- чекбоксы прямо в буфере (строка под курсором остаётся исходным текстом),
-- snacks.nvim (только модуль image) показывает картинки внутри текста через
-- kitty graphics protocol, его умеет ghostty. Не-PNG картинки конвертирует
-- ImageMagick (`magick`, ставится Nix: home/dev.nix в nix-репо).
-- Парсеры markdown и markdown_inline ставит config/plugins/treesitter.lua.
-- Читать без риска поправить файл: `md файл.md` (алиас на `nvim -R`).
return {
  {
    "MeanderingProgrammer/render-markdown.nvim",
    ft = { "markdown" },
    dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-tree/nvim-web-devicons" },
    opts = {},
  },

  -- snacks требует lazy = false: модули подключаются при старте.
  -- Остальные модули snacks выключены, пока их не включить здесь же.
  {
    "folke/snacks.nvim",
    priority = 1000,
    lazy = false,
    opts = {
      image = { enabled = true },
    },
  },
}

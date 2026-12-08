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
    -- В options.lua wrap = false для всего; Markdown — это абзацы в одну
    -- строку, поэтому здесь перенос по словам, с отступом как у начала
    -- строки (списки, callout'ы). showbreak/breakindentopt — сочетание из
    -- README плагина, при нём полоса callout'а продолжается на переносах.
    init = function()
      vim.api.nvim_create_autocmd("FileType", {
        group = vim.api.nvim_create_augroup("user_markdown_wrap", { clear = true }),
        pattern = "markdown",
        callback = function()
          vim.wo[0][0].wrap = true
          vim.wo[0][0].linebreak = true
          vim.wo[0][0].breakindent = true
          vim.wo[0][0].breakindentopt = ""
          vim.wo[0][0].showbreak = "  "
        end,
      })
    end,
    opts = {
      quote = { repeat_linebreak = true },
    },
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

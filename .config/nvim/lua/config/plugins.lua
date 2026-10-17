-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({
    "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath
  })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
      { "\nPress any key to exit..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end
vim.opt.rtp:prepend(lazypath)

-- Лидеры
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- Настройка lazy.nvim
require("lazy").setup({
  spec = {
    -- Тема
    {
      "ellisonleao/gruvbox.nvim",
      priority = 1000,
      config = function()
        vim.o.background = "dark" -- или "light"
        require("gruvbox").setup({})
        vim.cmd("colorscheme gruvbox")
      end,
    },

    {
        "goolord/alpha-nvim",
        dependencies = { "nvim-tree/nvim-web-devicons" },
    },

    {
        "nvzone/typr",
        dependencies = "nvzone/volt",
        opts = {},
        cmd = { "Typr", "TyprStats" },
    }, 

    {
      "folke/which-key.nvim",
      event = "VeryLazy",
    },

    {
      "akinsho/bufferline.nvim",
      dependencies = "nvim-tree/nvim-web-devicons",
      config = function()
        require("bufferline").setup({
          options = {
            mode = "buffers",
            separator_style = "slant", -- варианты: "slant", "slope", "thick", "thin"
            hover = { enabled = true, delay = 200, reveal = {'close'} },
            show_buffer_close_icons = true,
            show_close_icon = false,
            always_show_bufferline = true,
          }
        })
      end
    },


    -- Файловый менеджер (Neo-tree v3; полный конфиг в config/plugins/neotree.lua)
    {
      "nvim-neo-tree/neo-tree.nvim",
      branch = "v3.x",
      dependencies = {
        "nvim-lua/plenary.nvim",
        "nvim-tree/nvim-web-devicons",
        "MunifTanjim/nui.nvim",
      },
    },

    -- Git signs -> см. config/specs/git.lua

    -- Hop for fast motion
    -- {
    --    "phaazon/hop.nvim", branch = "v2", config = function()
    --    require("hop").setup()
    --    vim.api.nvim_set_keymap("n", "<leader><leader>s", ":HopWord<CR>", { silent = true })
    --  end
    --},
    -- Flash.nvim (Замена Hop)
    {
      "folke/flash.nvim",
      event = "VeryLazy",
      opts = {},
      keys = {
        { "s", mode = { "n", "x", "o" }, function() require("flash").jump() end, desc = "Flash" },
        { "S", mode = { "n", "x", "o" }, function() require("flash").treesitter() end, desc = "Flash Treesitter" },
      },
    },

    -- Автоматические пары скобок
    {
      "windwp/nvim-autopairs",
      event = "InsertEnter",
      opts = {} -- эквивалентно require("nvim-autopairs").setup({})
    },

    -- Умное комментирование (gcc / gc)
    {
      "numToStr/Comment.nvim",
      opts = {},
      event = "VeryLazy",
    },

    -- Удобный терминал
    {
      "akinsho/toggleterm.nvim",
      version = "*",
      config = function()
        require("toggleterm").setup({
          open_mapping = [[<c-\>]], -- Открыть/закрыть терминал на Ctrl+\
          direction = 'float',      -- Плавающее окно
          float_opts = {
            border = 'curved',      -- Скругленные края
          },
        })

        -- Lazygit во floating-терминале (нужен установленный lazygit)
        local Terminal = require("toggleterm.terminal").Terminal
        local lazygit = Terminal:new({
          cmd = "lazygit",
          hidden = true,
          direction = "float",
          float_opts = { border = "curved" },
        })
        vim.keymap.set("n", "<leader>gg", function()
          if vim.fn.executable("lazygit") == 0 then
            vim.notify("lazygit не найден в PATH", vim.log.levels.WARN)
            return
          end
          lazygit:toggle()
        end, { desc = "Lazygit" })
      end
    },

    -- Форматирование кода (замена null-ls)
    {
      "stevearc/conform.nvim",
      opts = {
        formatters_by_ft = {
          lua = { "stylua" },
          python = { "isort", "black" },
          yaml = { "prettier" },
          json = { "prettier" },
          html = { "prettier" },
          bash = { "shfmt" },
          sh = { "shfmt" },
          c = { "clang-format" },
          cpp = { "clang-format" },
          markdown = { "prettier" },
          ["*"] = { "codespell" }, -- Ищет опечатки во всех типах файлов
        },
        -- :FormatToggle выключает/включает автоформат при сохранении
        format_on_save = function(bufnr)
          if vim.g.disable_autoformat or vim.b[bufnr].disable_autoformat then
            return
          end
          return { timeout_ms = 1000, lsp_format = "fallback" }
        end,
      },
      init = function()
        vim.api.nvim_create_user_command("FormatToggle", function()
          vim.g.disable_autoformat = not vim.g.disable_autoformat
          vim.notify("Автоформат: " .. (vim.g.disable_autoformat and "выключен" or "включен"))
        end, { desc = "Toggle format on save" })
      end,
    },

    -- Статус-бар
    { "nvim-lualine/lualine.nvim", dependencies = { "nvim-tree/nvim-web-devicons" } },

    -- Поиск и навигация
    { "nvim-telescope/telescope.nvim", dependencies = { "nvim-lua/plenary.nvim" } },

    -- Подсветка синтаксиса
    { "nvim-treesitter/nvim-treesitter", lazy = false, build = ":TSUpdate" },

    -- Neoscroll (плавный скролл)
    {
      "karb94/neoscroll.nvim",
      config = function()
        require('neoscroll').setup({
          mappings = {'<C-u>', '<C-d>', '<C-b>', '<C-f>', '<C-y>', '<C-e>', 'zt', 'zz', 'zb'},
          hide_cursor = true,          -- Скрывать курсор при скролле
          stop_eof = true,             -- Останавливаться на конце файла
          respect_scrolloff = false,   -- Учитывать scrolloff
          cursor_scrolls_alone = true, -- Курсор двигается отдельно
        })
      end
    },

    -- Smear Cursor (эффект "тянущегося" курсора)
    {
      "sphamba/smear-cursor.nvim",
      opts = {
        smear_between_buffers = true,
        smear_between_neighbor_lines = true,
        cursor_color = "#fab387", -- Цвет под Gruvbox подходит отлично
      },
    },

    -- LSP + Mason + Completion
    { "williamboman/mason.nvim" },
    { "williamboman/mason-lspconfig.nvim" },
    { "neovim/nvim-lspconfig" },

    {
      "hrsh7th/nvim-cmp",
      dependencies = {
        "hrsh7th/cmp-nvim-lsp",
        "hrsh7th/cmp-buffer",
        "hrsh7th/cmp-path",
        "hrsh7th/cmp-cmdline",
        "L3MON4D3/LuaSnip",
        "saadparwaiz1/cmp_luasnip",
      },
    },

    {
      "folke/todo-comments.nvim",
      event = { "BufReadPost", "BufNewFile" },
      cmd = { "TodoTelescope", "TodoTrouble", "TodoQuickFix" },
      config = function()
        require("todo-comments").setup({
          signs = true, -- показывать в gutter
          keywords = {
            FIX = { icon = " ", color = "error" },
            TODO = { icon = " ", color = "info" },
            HACK = { icon = " ", color = "warning" },
            WARN = { icon = " ", color = "warning" },
            NOTE = { icon = " ", color = "hint" },
          },
          highlight = {
            keyword = "wide",
            after = "",
          },
        })
      end
    },
    {
      "itchyny/vim-cursorword",
      event = {"BufRead", "BufNewFile"},
      config = function()
        vim.cmd([[
          augroup user_plugin_cursorword
            autocmd!
            autocmd FileType neo-tree,alpha,TelescopePrompt,Trouble,lspsagafinder,dashboard,vista let b:cursorword = 0
            autocmd WinEnter * if &diff || &pvw | let b:cursorword = 0 | endif
            autocmd InsertEnter * let b:cursorword = 0
            autocmd InsertLeave * let b:cursorword = 1
          augroup END
        ]])
      end
    },

    -- Новые плагины лежат в lua/config/specs/*.lua (удалил файл = убрал группу плагинов)
    { import = "config.specs" },
  },

  install = { colorscheme = { "habamax" } },
  checker = { enabled = true, notify = false },
  change_detection = { notify = false },
  performance = {
    rtp = {
      disabled_plugins = { "gzip", "tarPlugin", "tohtml", "tutor", "zipPlugin" },
    },
  },
})

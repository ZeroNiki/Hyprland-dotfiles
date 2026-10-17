-- Базовые опции Neovim
local opt = vim.opt

opt.clipboard = "unnamedplus"

opt.number = true          -- Номера строк
opt.relativenumber = true  -- Относительные номера
opt.tabstop = 4
opt.shiftwidth = 4
opt.expandtab = true       -- Пробелы вместо табов
opt.smartindent = true
opt.wrap = false
opt.termguicolors = true   -- Цвета в терминале
opt.cursorline = true
opt.scrolloff = 8
opt.sidescrolloff = 8

-- Поиск
opt.ignorecase = true
opt.smartcase = true       -- регистр важен, только если есть заглавные
opt.inccommand = "split"   -- живой предпросмотр :s

-- Окна
opt.splitright = true
opt.splitbelow = true
opt.signcolumn = "yes"     -- колонка знаков не "прыгает"

-- Ввод и отзывчивость
opt.mouse = "a"
opt.timeoutlen = 400       -- время на leader-последовательность (Space на большом пальце)
opt.updatetime = 250
opt.confirm = true         -- спрашивать вместо ошибки при выходе с несохранёнными
opt.breakindent = true
opt.showmode = false       -- режим уже показывает lualine

-- История
opt.undofile = true        -- undo переживает перезапуск
opt.swapfile = false

-- Автодополнение
opt.completeopt = { "menu", "menuone", "noselect" }

-- Невидимые символы
opt.list = true
opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" }

-- Фолды (включаются treesitter'ом), по умолчанию всё развёрнуто
opt.foldlevel = 99
opt.foldlevelstart = 99

-- Нормальный режим работает при русской раскладке (только буквы)
opt.langmap = "ФИСВУАПРШОЛДЬТЩЗЙКЫЕГМЦЧНЯ;ABCDEFGHIJKLMNOPQRSTUVWXYZ,фисвуапршолдьтщзйкыегмцчня;abcdefghijklmnopqrstuvwxyz"

-- Скруглённые рамки у всех floating-окон (Neovim 0.11+)
if vim.fn.exists("&winborder") == 1 then
  opt.winborder = "rounded"
end


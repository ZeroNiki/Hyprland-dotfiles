-- Лид-клавиша = пробел
vim.g.mapleader = " "

local map = vim.keymap.set

-- Быстрый выход из insert
map("i", "jj", "<Esc>")

-- Навигация по окнам
map("n", "<C-h>", "<C-w>h")
map("n", "<C-j>", "<C-w>j")
map("n", "<C-k>", "<C-w>k")
map("n", "<C-l>", "<C-w>l")

-- Удобный поиск
map("n", "<leader>h", ":nohlsearch<CR>")

-- Перемещение между буферами
vim.keymap.set("n", "<S-h>", ":BufferLineCyclePrev<CR>", { silent = true })
vim.keymap.set("n", "<S-l>", ":BufferLineCycleNext<CR>", { silent = true })

-- Закрытие текущего буфера
vim.keymap.set("n", "<C-q>", ":bdelete<CR>", { silent = true })

-- For work with todo
vim.keymap.set("n", "]t", ":TodoTelescope<CR>", { silent = true }) -- TODO
vim.keymap.set("n", "[t", ":TodoTelescope<CR>", { silent = true }) -- предыдущий TODO
vim.keymap.set("n", "<leader>ft", ":TodoTelescope<CR>", { silent = true }) -- все TODO через Telescope

-- ======================================================================
-- Дополнения под split-клавиатуру Sofle (всё выше не менялось).
-- Принципы: Space-leader под большим пальцем, без F-клавиш и стрелок
-- (на Sofle они на слое), без аккордов из 3+ клавиш.
-- ======================================================================

-- Сплиты окон
map("n", "<leader>v", "<cmd>vsplit<CR>", { desc = "Vertical split" })
map("n", "<leader>-", "<cmd>split<CR>", { desc = "Horizontal split" })

-- Изменение размера окон без стрелок (Alt + hjkl)
map("n", "<A-h>", "<cmd>vertical resize -3<CR>", { desc = "Window narrower" })
map("n", "<A-l>", "<cmd>vertical resize +3<CR>", { desc = "Window wider" })
map("n", "<A-j>", "<cmd>resize -2<CR>", { desc = "Window shorter" })
map("n", "<A-k>", "<cmd>resize +2<CR>", { desc = "Window taller" })

-- Visual: двигать выделенные строки с home row (без модификаторов)
map("x", "J", ":m '>+1<CR>gv=gv", { silent = true, desc = "Move selection down" })
map("x", "K", ":m '<-2<CR>gv=gv", { silent = true, desc = "Move selection up" })

-- Visual: после > и < выделение остаётся
map("x", "<", "<gv")
map("x", ">", ">gv")

-- Вставка поверх выделения не затирает регистр
map("x", "<leader>p", [["_dP]], { desc = "Paste without yanking" })

-- Поиск: курсор остаётся по центру экрана
map("n", "n", "nzzzv")
map("n", "N", "Nzzzv")

-- Терминал: выход в normal по двойному Esc и навигация по окнам
map("t", "<Esc><Esc>", [[<C-\><C-n>]], { desc = "Terminal: normal mode" })
map("t", "<C-h>", "<cmd>wincmd h<CR>")
map("t", "<C-j>", "<cmd>wincmd j<CR>")
map("t", "<C-k>", "<cmd>wincmd k<CR>")
map("t", "<C-l>", "<cmd>wincmd l<CR>")

local telescope = require("telescope")

telescope.setup({
  defaults = {
    layout_strategy = "horizontal",
    layout_config = { width = 0.9, height = 0.8 },
    file_ignore_patterns = { "^%.git/", "node_modules/", "__pycache__/", "%.terraform/" },
  },
  pickers = {
    find_files = { hidden = true },
  },
  extensions = {
    ["ui-select"] = { require("telescope.themes").get_dropdown() },
  },
})

-- Расширения (если плагины установлены)
pcall(telescope.load_extension, "fzf")
pcall(telescope.load_extension, "ui-select")

-- Горячие клавиши
vim.keymap.set("n", "<leader>ff", "<cmd>Telescope find_files<CR>", { desc = "Найти файл" })
vim.keymap.set("n", "<leader>fg", "<cmd>Telescope live_grep<CR>", { desc = "Греп по проекту" })
vim.keymap.set("n", "<leader>fb", "<cmd>Telescope buffers<CR>", { desc = "Открытые буферы" })
vim.keymap.set("n", "<leader>fh", "<cmd>Telescope help_tags<CR>", { desc = "Поиск по help" })

-- Новые
vim.keymap.set("n", "<leader>fw", "<cmd>Telescope grep_string<CR>", { desc = "Слово под курсором" })
vim.keymap.set("n", "<leader>fd", "<cmd>Telescope diagnostics<CR>", { desc = "Диагностики" })
vim.keymap.set("n", "<leader>fk", "<cmd>Telescope keymaps<CR>", { desc = "Список хоткеев" })
vim.keymap.set("n", "<leader>fs", "<cmd>Telescope lsp_document_symbols<CR>", { desc = "Символы файла" })
vim.keymap.set("n", "<leader>/", "<cmd>Telescope current_buffer_fuzzy_find<CR>", { desc = "Поиск в буфере" })

local alpha = require("alpha")
local dashboard = require("alpha.themes.dashboard")

dashboard.section.header.val = {
  "                                                     ",
  "      ███╗   ██╗██╗   ██╗██╗███╗   ███╗             ",
  "      ████╗  ██║██║   ██║██║████╗ ████║             ",
  "      ██╔██╗ ██║██║   ██║██║██╔████╔██║             ",
  "      ██║╚██╗██║╚██╗ ██╔╝██║██║╚██╔╝██║             ",
  "      ██║ ╚████║ ╚████╔╝ ██║██║ ╚═╝ ██║             ",
  "      ╚═╝  ╚═══╝  ╚═══╝  ╚═╝╚═╝     ╚═╝             ",
  "                                                     ",
}

dashboard.section.buttons.val = {
  dashboard.button("f", "  Find file", ":Telescope find_files<CR>"),
  dashboard.button("e", "  New file", ":ene <BAR> startinsert<CR>"),
  dashboard.button("r", "  Recent files", ":Telescope oldfiles<CR>"),
  dashboard.button("g", "  Find text", ":Telescope live_grep<CR>"),
  dashboard.button("n", "  File tree", ":Neotree toggle left<CR>"),
  dashboard.button("l", "  Plugins", ":Lazy<CR>"),
  dashboard.button("c", "  Config", ":e $MYVIMRC | :cd %:p:h<CR>"),
  dashboard.button("q", "  Quit", ":qa<CR>"),
}

-- Минималистичные цвета в тон темы, без хардкода hex
dashboard.section.header.opts.hl = "Function"
dashboard.section.buttons.opts.inherit = { hl = "Keyword" }
for _, button in ipairs(dashboard.section.buttons.val) do
  button.opts.hl_shortcut = "Number"
end

-- Футер: реальная статистика lazy.nvim (кол-во плагинов, время старта)
local function footer()
  local stats = require("lazy").stats()
  local ms = math.floor(stats.startuptime * 100 + 0.5) / 100
  return { ("%d плагинов · запуск за %sмс"):format(stats.count, ms) }
end
dashboard.section.footer.val = footer()
dashboard.section.footer.opts.hl = "Comment"

alpha.setup(dashboard.config)

-- Обновить футер, когда lazy.nvim досчитает финальную статистику (точное
-- startuptime известно только после UIEnter)
vim.api.nvim_create_autocmd("User", {
  pattern = "LazyVimStarted",
  callback = function()
    pcall(function()
      dashboard.section.footer.val = footer()
      vim.cmd("AlphaRedraw")
    end)
  end,
})

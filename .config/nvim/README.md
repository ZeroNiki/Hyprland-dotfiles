# Моя конфигурация Neovim

Модульная конфигурация на `lazy.nvim`, оптимизированная под сплит-клавиатуру
**Sofle** (упор на `<leader>` = пробел под большим пальцем, минимум аккордов
и F-клавиш) и тему **Gruvbox**.

## 1. Требования для установки

| Инструмент | Для чего |
| --- | --- |
| **Neovim ≥ 0.10** (разработано на 0.12) | сам редактор |
| **git** | клонирование `lazy.nvim` и плагинов |
| **ripgrep** (`rg`) | `Telescope live_grep`, `grug-far` |
| **make** + компилятор (`base-devel`/`build-essential`) | сборка `telescope-fzf-native` |
| **tree-sitter CLI** | парсеры `nvim-treesitter` (ветка `main`) |
| **Node.js / npm** | часть LSP-серверов через Mason |
| **Нерд-шрифт** (Nerd Font) | иконки `nvim-web-devicons`, lualine, neo-tree |
| **lazygit** (опц.) | `<leader>gg` — git-интерфейс во floating-терминале |

Установка: склонировать в `~/.config/nvim` и запустить `nvim` — `lazy.nvim`
подтянется и установит все плагины автоматически при первом старте.

## 2. Структура проекта

```
init.lua                       -- точка входа: порядок require
lua/config/
├── options.lua                 -- опции редактора (отступы, поиск, UI)
├── keymaps.lua                 -- базовые keymaps, не зависящие от плагинов
├── autocmds.lua                -- автокоманды (yank-подсветка, auto-mkdir и т.д.)
├── plugins.lua                 -- bootstrap lazy.nvim + основной spec
├── plugins/                    -- конфиг плагинов, которым нужна логика после setup()
│   ├── alpha.lua                -- стартовый dashboard
│   ├── cmp.lua                  -- автодополнение (nvim-cmp)
│   ├── lsp.lua                  -- mason + lspconfig + диагностика
│   ├── lualine.lua              -- статус-бар
│   ├── neotree.lua              -- файловый менеджер + keymaps <leader>n/i
│   ├── telescope.lua            -- fuzzy-поиск + keymaps <leader>f*
│   ├── treesitter.lua           -- подсветка/отступы/фолды
│   └── whichkey.lua             -- группы и описания горячих клавиш (popup)
└── specs/                      -- "плоские" plugin-спеки без доп. логики;
    ├── coding.lua                -- lazydev, LuaSnip, lspkind, mason-tool-installer, telescope-доп.
    ├── editor.lua                -- vim-sleuth, mini.ai, harpoon, grug-far
    ├── git.lua                   -- gitsigns
    └── ui.lua                    -- indent-blankline, fidget, treesitter-context, trouble
```

Удаление файла из `specs/` отключает всю группу плагинов, не трогая остальной
конфиг — так проще экспериментировать.

> Исторически в `lua/config/` рядом с `plugins/` лежали дублирующие файлы
> (`lsp.lua`, `cmp.lua`, `lualine.lua`, `neotree.lua`, `telescope.lua`,
> `treesitter.lua`) — они никуда не подключались из `init.lua` и были
> удалены при аудите как мёртвый код.

## 3. Плагины

### Оформление и интерфейс
- **gruvbox.nvim** — цветовая схема.
- **alpha-nvim** — минималистичный dashboard при запуске без аргументов, с
  живой статистикой `lazy.nvim` (кол-во плагинов, время старта).
- **bufferline.nvim** — строка буферов сверху (`slant`-разделители).
- **lualine.nvim** — статус-бар (режим, git-ветка, diff, диагностика).
- **indent-blankline.nvim** — направляющие отступов.
- **smear-cursor.nvim** — плавный «тянущийся» курсор.
- **neoscroll.nvim** — плавный скролл.
- **fidget.nvim** — индикатор прогресса LSP в углу экрана.
- **nvim-treesitter-context** — «липкий» заголовок функции/класса.
- **vim-cursorword** — подсветка слова под курсором.

### Файлы и навигация
- **neo-tree.nvim** (v3.x) — боковое дерево файлов с git-статусом и диагностикой.
- **telescope.nvim** (+ `telescope-fzf-native`, `telescope-ui-select`) — fuzzy-поиск.
- **harpoon** (harpoon2) — мгновенные переходы между 3–4 рабочими файлами.
- **flash.nvim** — прыжки по экрану по меткам.
- **which-key.nvim** — popup-подсказки по горячим клавишам.

### Редактирование и код
- **vim-sleuth** — автоопределение отступов под файл.
- **mini.ai** — расширенные text objects.
- **Comment.nvim** — `gcc`/`gc`.
- **nvim-autopairs** — автозакрытие скобок/кавычек.
- **nvim-treesitter** — подсветка синтаксиса, отступы, фолды через AST.
- **mason.nvim + mason-lspconfig + nvim-lspconfig** — LSP-сервера:
  `lua_ls`, `pyright`, `ts_ls`, `clangd`, `bashls`, `terraformls`, `yamlls`, `jsonls`.
- **nvim-cmp** (+ `cmp-nvim-lsp`, `cmp-buffer`, `cmp-path`, `cmp-cmdline`,
  `LuaSnip`, `friendly-snippets`, `lspkind`) — автодополнение.
- **mason-tool-installer.nvim** — автоустановка форматтеров (`stylua`, `black`,
  `prettier`, `shfmt`, `codespell`, `clang-format`).
- **conform.nvim** — форматирование при сохранении (`:FormatToggle` — вкл/выкл).
- **grug-far.nvim** — поиск/замена по всему проекту.
- **gitsigns.nvim** — изменения git в gutter + hunk-действия.
- **trouble.nvim** — панель диагностик/TODO/quickfix.
- **todo-comments.nvim** — подсветка `TODO`/`FIX`/`HACK`/`NOTE` + поиск.
- **toggleterm.nvim** — floating-терминал и быстрый `lazygit`.
- **lazydev.nvim** — подсказки API Neovim при редактировании самого конфига.

> При аудите удалён `nvzone/typr` (и зависимость `nvzone/volt`) — тренажёр
> скорости печати, не несущий пользы для разработки.

## 4. Горячие клавиши

### Файлы и проект
| Клавиша | Действие |
| --- | --- |
| `<leader>n` | **Neo-tree: сайдбар** слева (toggle) |
| `<leader>i` | **Neo-tree: floating-окно** (toggle) |
| `<leader>ff` | Найти файл (Telescope) |
| `<leader>fg` | Live grep по проекту |
| `<leader>fb` | Список буферов |
| `<leader>fh` | Поиск по `:help` |
| `<leader>fr` | Недавние файлы |
| `<leader>fn` | Новый файл |
| `<leader>ft` | Найти TODO (Telescope) |
| `<leader>fw` | Слово под курсором |
| `<leader>fd` | Диагностики проекта |
| `<leader>fk` | Список всех keymaps |
| `<leader>fs` | Символы файла (LSP) |
| `<leader>/` | Поиск в текущем буфере |
| `<leader>a` / `<leader>m` | Harpoon: добавить файл / меню |
| `<leader>1`–`<leader>4` | Harpoon: перейти к файлу 1–4 |

### Окна и буферы
| Клавиша | Действие |
| --- | --- |
| `<C-h/j/k/l>` | Перейти между окнами |
| `<leader>v` / `<leader>-` | Вертикальный / горизонтальный сплит |
| `<A-h/j/k/l>` | Изменить размер текущего окна |
| `<S-h>` / `<S-l>` | Предыдущий / следующий буфер |
| `<C-q>` | Закрыть буфер |
| `<leader>w` | Сохранить файл (`:w`) |
| `<leader>q` | Выйти (`:q`) |

### Редактирование и движение
| Клавиша | Действие |
| --- | --- |
| `jj` (insert) | Выйти в normal |
| `s` / `S` | Flash: прыжок / прыжок по Treesitter-узлам |
| `<leader>ss` | Flash jump (дубль через which-key) |
| Visual `J` / `K` | Сдвинуть выделение вниз/вверх |
| Visual `<` / `>` | Сдвинуть блок с сохранением выделения |
| Visual `<leader>p` | Вставить без перезаписи регистра |
| `n` / `N` | Следующий/предыдущий результат поиска (центр экрана) |
| `<leader>h` | Сбросить подсветку поиска |
| `<leader>sr` | Grug-far: поиск и замена по проекту |
| `<leader>cf` | Форматировать файл (conform.nvim) |
| `:FormatToggle` | Вкл/выкл автоформат при сохранении |

### LSP и диагностика
| Клавиша | Действие |
| --- | --- |
| `gd` / `gD` | Definition / Declaration |
| `K` | Hover docs |
| `grn` | Rename |
| `gra` | Code action |
| `grr` | References |
| `gri` | Implementation |
| `grt` | Type definition |
| `gO` | Document symbols |
| `gs` | Signature help |
| `gx` | Открыть файл/URL под курсором |
| `[d` / `]d` | Предыдущая / следующая диагностика |
| `<leader>ld` | Диагностика строки (float) |
| `<leader>lq` | Список диагностик в loclist |
| `<leader>lh` | Переключить inlay hints |
| `<leader>xx` / `<leader>xb` | Trouble: диагностики проекта / буфера |
| `<leader>xs` | Trouble: символы |
| `<leader>xt` | Trouble: TODO |
| `<leader>xq` | Trouble: quickfix |
| `]t` / `[t` | Следующий/предыдущий TODO |

### Git и терминал
| Клавиша | Действие |
| --- | --- |
| `<leader>gg` | Lazygit (floating-терминал) |
| `<leader>tt` | Toggleterm (floating-терминал) |
| `<C-\>` | Toggleterm (альтернативный биндинг) |
| `]h` / `[h` | Следующий/предыдущий git-hunk |
| `<leader>gs` / `<leader>gr` | Stage / reset hunk (или выделения) |
| `<leader>gp` | Preview hunk |
| `<leader>gb` | Blame строки |
| `<leader>gd` | Diff файла |

Полный список всегда доступен через `<leader>fk` (Telescope) или просто по
`<leader>` — всплывёт popup which-key.

## 5. Известные особенности

- Включён `opt.langmap`, чтобы normal-mode команды (`hjkl`, `dd` и т.д.)
  работали при русской раскладке клавиатуры.
- `opt.confirm = true` — при выходе с несохранёнными изменениями будет
  предложено сохранить, а не ошибка.
- Фолды включает сам `nvim-treesitter` через `vim.treesitter.foldexpr`,
  по умолчанию всё развёрнуто (`foldlevel = 99`).

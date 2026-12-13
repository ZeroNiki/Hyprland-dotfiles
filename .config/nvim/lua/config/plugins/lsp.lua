-- Подключаем mason
require("mason").setup({ ui = { border = "rounded" } })

-- LSP сервера
local servers = {
  "lua_ls",
  "pyright",
  "ruff", -- линтер Python (ruff server), форматирует conform
  "ts_ls",
  "clangd",
  "bashls",
  "terraformls",
  "yamlls",
  "jsonls",
  "nixd",
}

-- Автоматическая интеграция mason + lspconfig.
-- ensure_installed пуст: на NixOS бинарники, скачанные mason, часто не
-- запускаются (динамическая линковка), поэтому все серверы ставит Home
-- Manager (home/home.nix в nix-репо) и vim.lsp.enable находит их в PATH.
require("mason-lspconfig").setup({
  ensure_installed = {},
})

-- Диагностики: аккуратный вид, сортировка по важности
vim.diagnostic.config({
  severity_sort = true,
  update_in_insert = false,
  float = { border = "rounded", source = true },
  virtual_text = { spacing = 2, prefix = "●" },
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = "✘",
      [vim.diagnostic.severity.WARN] = "▲",
      [vim.diagnostic.severity.INFO] = "●",
      [vim.diagnostic.severity.HINT] = "⚑",
    },
  },
})

-- Общие ключи (на LspAttach, действуют только в буферах с LSP)
vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("user_lsp_attach", { clear = true }),
  callback = function(ev)
    local opts = { buffer = ev.buf, noremap = true, silent = true }
    vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
    vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
    vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
    vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)

    -- Новое: переключатель inlay hints, если сервер их умеет
    local client = vim.lsp.get_client_by_id(ev.data.client_id)
    if client and client:supports_method("textDocument/inlayHint") then
      vim.keymap.set("n", "<leader>lh", function()
        local enabled = vim.lsp.inlay_hint.is_enabled({ bufnr = ev.buf })
        vim.lsp.inlay_hint.enable(not enabled, { bufnr = ev.buf })
      end, { buffer = ev.buf, silent = true, desc = "Toggle inlay hints" })
    end
  end,
})

-- capabilities для nvim-cmp — для всех серверов сразу
vim.lsp.config("*", {
  capabilities = require("cmp_nvim_lsp").default_capabilities(),
})

-- Настройки отдельных серверов
-- clangd: индекс всего проекта в фоне и проверки clang-tidy прямо в диагностике
vim.lsp.config("clangd", {
  cmd = { "clangd", "--background-index", "--clang-tidy", "--header-insertion=never" },
})

vim.lsp.config("lua_ls", {
  settings = {
    Lua = {
      workspace = { checkThirdParty = false },
      completion = { callSnippet = "Replace" },
      hint = { enable = true },
    },
  },
})

-- nixd: пакеты и опции NixOS / Home Manager берутся из flake в /etc/nixos,
-- так что автодополнение и hover знают ровно ту ревизию nixpkgs из flake.lock
local flake = '(builtins.getFlake "/etc/nixos")'
vim.lsp.config("nixd", {
  settings = {
    nixd = {
      nixpkgs = { expr = "import " .. flake .. ".inputs.nixpkgs { }" },
      formatting = { command = { "nixfmt" } },
      options = {
        nixos = { expr = flake .. ".nixosConfigurations.gigabyte-nixos.options" },
        home_manager = {
          expr = flake .. ".nixosConfigurations.gigabyte-nixos.options.home-manager.users.type.getSubOptions [ ]",
        },
      },
    },
  },
})

-- Подключаем сервера
vim.lsp.enable(servers)

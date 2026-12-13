-- nvim-treesitter (ветка main): парсеры ставятся через install(),
-- подсветка/отступы/фолды включаются на FileType.
-- Нужны: tree-sitter CLI и C-компилятор.
local ok, ts = pcall(require, "nvim-treesitter")
if not ok then
  return
end

ts.install({
  "c", "make", "printf", "lua", "vim", "vimdoc", "query", "python",
  "javascript", "typescript", "tsx", "html", "css",
  "bash", "json", "yaml", "markdown", "markdown_inline",
  "hcl", "terraform", "regex", "nix",
})

vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("user_treesitter", { clear = true }),
  callback = function(args)
    -- pcall: для filetype без парсера просто ничего не происходит
    if pcall(vim.treesitter.start, args.buf) then
      vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
      vim.wo[0][0].foldexpr = "v:lua.vim.treesitter.foldexpr()"
      vim.wo[0][0].foldmethod = "expr"
    end
  end,
})

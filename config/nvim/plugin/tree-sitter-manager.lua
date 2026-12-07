vim.pack.add { 'https://github.com/romus204/tree-sitter-manager.nvim' }

require('tree-sitter-manager').setup {
  auto_install = true,
  noauto_install = vim.g.tsignore,
}

-- for indent
vim.api.nvim_create_autocmd("FileType", {
  callback = function(args)
    if vim.b[args.buf].ts_highlight then
      vim.bo[args.buf].syntax = "ON"
    end
  end,
})

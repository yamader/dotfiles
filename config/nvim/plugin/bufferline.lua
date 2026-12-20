vim.pack.add { 'https://github.com/akinsho/bufferline.nvim' }

require('bufferline').setup {
  options = {
    show_buffer_close_icons = false,
    always_show_bufferline = false,
    offsets = {
      {
        filetype = 'neo-tree',
        separator = true,
      },
    },
    persist_buffer_sort = false,
  },
}

vim.keymap.set({ 'n', 'i' }, '<C-Tab>', '<Cmd>BufferLineCycleNext<CR>')
vim.keymap.set({ 'n', 'i' }, '<C-S-Tab>', '<Cmd>BufferLineCyclePrev<CR>')
vim.keymap.set({ 'n', 'i' }, '<C-S-L>', '<Cmd>BufferLineMoveNext<CR>')
vim.keymap.set({ 'n', 'i' }, '<C-S-H>', '<Cmd>BufferLineMovePrev<CR>')

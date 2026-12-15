-- File explorer that lets you edit the filesystem like a normal buffer

local gh = require('custom.utils').gh

-- [[ oil.nvim ]]
--  See `:help oil`
--
--  Open the parent directory with `-`, then edit the buffer to rename,
--  create, delete or move files, and `:w` to apply the changes.
vim.pack.add { gh 'stevearc/oil.nvim' }

require('oil').setup {
  -- Take over directory buffers (e.g. `nvim .` or `:e src/`)
  default_file_explorer = true,
  view_options = {
    show_hidden = true,
  },
}

vim.keymap.set('n', '-', '<cmd>Oil<CR>', { desc = 'Open parent directory (oil)' })

-- Highlight TODO, NOTE, etc. in comments

local gh = require('custom.utils').gh

-- Highlight todo, notes, etc in comments
vim.pack.add { gh 'folke/todo-comments.nvim' }
require('todo-comments').setup { signs = false }

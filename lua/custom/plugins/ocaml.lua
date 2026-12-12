-- OCaml support on top of ocamllsp

local gh = require('custom.utils').gh

-- [[ OCaml ]]
-- Merlin-style commands on top of ocamllsp (type enclosing, holes, ml/mli switch).
-- See https://github.com/tarides/ocaml.nvim
-- Keymaps live under <leader>o to avoid clashing with <leader>s (search) and <leader>t (toggle).
vim.pack.add { gh 'tarides/ocaml.nvim' }
require('ocaml').setup {
  keymaps = {
    jump_next_hole = '<leader>on',
    jump_prev_hole = '<leader>op',
    construct = '<leader>oc',
    jump = '<leader>oj',
    phrase_prev = '<leader>o[',
    phrase_next = '<leader>o]',
    infer = '<leader>oi',
    switch_ml_mli = '<leader>os',
    type_enclosing = '<leader>ot',
    type_enclosing_grow = '<Up>',
    type_enclosing_shrink = '<Down>',
    type_enclosing_increase = '<Right>',
    type_enclosing_decrease = '<Left>',
  },
}

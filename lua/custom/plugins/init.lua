-- Plugin configurations, one file per plugin (or group of related plugins).
--
-- Loaded explicitly, in order: some plugins depend on others being set up first
-- (e.g. the colorscheme early, ocaml after lsp).
require 'custom.plugins.guess-indent'
require 'custom.plugins.gitsigns'
require 'custom.plugins.which-key'
require 'custom.plugins.colorscheme'
require 'custom.plugins.todo-comments'
require 'custom.plugins.mini'
require 'custom.plugins.oil'
require 'custom.plugins.telescope'
require 'custom.plugins.lsp'
require 'custom.plugins.ocaml'
require 'custom.plugins.conform'
require 'custom.plugins.lint'
require 'custom.plugins.completion'
require 'custom.plugins.treesitter'

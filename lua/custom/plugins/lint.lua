-- Linting with external tools, shown as diagnostics (like LSP ones)

local gh = require('custom.utils').gh

vim.pack.add { gh 'mfussenegger/nvim-lint' }

local lint = require 'lint'

-- Linters per filetype. A linter only runs if its executable is installed,
-- so listing one here before installing it is harmless.
lint.linters_by_ft = {
  -- hls 2.14 for GHC 9.10 ships without the hlint plugin, so hlint runs here.
  -- Install with `cabal install hlint`.
  haskell = { 'hlint' },
}

local function try_lint()
  local names = lint.linters_by_ft[vim.bo.filetype] or {}
  local available = vim.tbl_filter(function(name)
    local linter = lint.linters[name]
    local cmd = type(linter) == 'table' and linter.cmd or name
    if type(cmd) == 'function' then cmd = cmd() end
    return vim.fn.executable(cmd) == 1
  end, names)
  if #available > 0 then lint.try_lint(available) end
end

vim.api.nvim_create_autocmd({ 'BufEnter', 'BufWritePost', 'InsertLeave' }, {
  group = vim.api.nvim_create_augroup('custom-lint', { clear = true }),
  callback = function()
    -- Only lint buffers you can modify, to avoid noise in LSP hover pop-ups and the like
    if vim.bo.modifiable then try_lint() end
  end,
})

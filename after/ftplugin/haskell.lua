-- Haskell: ormolu (hls default formatter) uses 2 spaces and has no line length limit
vim.opt_local.shiftwidth = 2
vim.opt_local.tabstop = 2
vim.opt_local.expandtab = true
vim.opt_local.colorcolumn = ''

-- Apply hlint suggestions with `hlint --refactor`.
-- Requires hlint and apply-refact (`cabal install hlint apply-refact`).
local function hlint_refactor(at_cursor)
  if vim.fn.executable 'hlint' ~= 1 or vim.fn.executable 'refactor' ~= 1 then
    vim.notify('hlint refactor needs hlint and refactor (cabal install hlint apply-refact)', vim.log.levels.WARN)
    return
  end

  -- hlint works on the file on disk, so save first
  vim.cmd 'update'

  local refactor_options = '--inplace'
  if at_cursor then
    local row, col = unpack(vim.api.nvim_win_get_cursor(0))
    refactor_options = refactor_options .. string.format(' --pos %d,%d', row, col + 1)
  end

  local file = vim.api.nvim_buf_get_name(0)
  local result = vim.system({ 'hlint', file, '--no-exit-code', '--refactor', '--refactor-options=' .. refactor_options }, { text = true }):wait()
  if result.code ~= 0 then
    vim.notify('hlint --refactor failed:\n' .. (result.stderr or ''), vim.log.levels.ERROR)
    return
  end

  -- Reload the file changed on disk, keeping the cursor and scroll position
  local view = vim.fn.winsaveview()
  vim.cmd 'edit'
  vim.fn.winrestview(view)
end

vim.keymap.set('n', '<leader>r', function() hlint_refactor(true) end, { buffer = true, desc = 'hlint: apply suggestion under cursor' })
vim.keymap.set('n', '<leader>R', function() hlint_refactor(false) end, { buffer = true, desc = 'hlint: apply all suggestions in file' })

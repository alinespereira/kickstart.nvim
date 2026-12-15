-- Formatting

local gh = require('custom.utils').gh

-- [[ Formatting ]]
vim.pack.add { gh 'stevearc/conform.nvim' }

local util = require 'conform.util'

-- Filetypes formatted automatically on save.
-- Use :FormatToggle to turn it off/on globally, or :FormatToggle! for the current buffer only.
local format_on_save_filetypes = {
  elixir = true,
  go = true,
  haskell = true, -- no formatter below: falls back to hls, which formats with ormolu
  lua = true,
  ocaml = true,
  python = true,
  rust = true,
}

require('conform').setup {
  notify_on_error = false,
  format_on_save = function(bufnr)
    if vim.g.disable_autoformat or vim.b[bufnr].disable_autoformat then return nil end
    if not format_on_save_filetypes[vim.bo[bufnr].filetype] then return nil end
    -- mix format can take a while to start, so give it a bit more time.
    -- hls may still be loading the project right after opening a file.
    local timeout_ms = vim.bo[bufnr].filetype == 'haskell' and 3000 or 1000
    return { timeout_ms = timeout_ms }
  end,
  default_format_opts = {
    lsp_format = 'fallback', -- Use external formatters if configured below, otherwise use LSP formatting. Set to `false` to disable LSP formatting entirely.
  },
  formatters_by_ft = {
    elixir = { 'mix' },
    go = { 'gofmt' },
    lua = { 'stylua' },
    -- Only formats projects that have a .ocamlformat file
    ocaml = { 'ocamlformat' },
    python = { 'ruff_format' },
    rust = { 'rustfmt' },
  },
  formatters = {
    -- conform passes --enable-outside-detected-project, which makes ocamlformat format any file.
    -- Only run it when the project opted in with a .ocamlformat file.
    ocamlformat = {
      condition = function(_, ctx) return vim.fs.find('.ocamlformat', { upward = true, path = ctx.dirname })[1] ~= nil end,
    },
    -- Prefer the project's ruff (pinned by uv in .venv) over the global one installed by Mason
    ruff_format = {
      command = util.find_executable({ '.venv/bin/ruff' }, 'ruff'),
    },
  },
}

vim.keymap.set({ 'n', 'v' }, '<leader>f', function() require('conform').format { async = true } end, { desc = '[F]ormat buffer' })

vim.api.nvim_create_user_command('FormatToggle', function(args)
  if args.bang then
    vim.b.disable_autoformat = not vim.b.disable_autoformat
    vim.notify('Format on save (buffer): ' .. (vim.b.disable_autoformat and 'off' or 'on'))
  else
    vim.g.disable_autoformat = not vim.g.disable_autoformat
    vim.notify('Format on save: ' .. (vim.g.disable_autoformat and 'off' or 'on'))
  end
end, { desc = 'Toggle format on save (! for current buffer only)', bang = true })

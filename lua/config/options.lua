-- Formatting is manual only: <leader>cf or :LazyFormat.
-- LazyVim checks this before its BufWritePre formatter.
vim.g.autoformat = false

-- Do not let ESLint rewrite code on save. Diagnostics still work.
vim.g.lazyvim_eslint_auto_format = false

-- Editor defaults.
vim.opt.scrolloff = 8
vim.opt.sidescrolloff = 8
vim.opt.wrap = false
vim.opt.confirm = true
vim.opt.splitright = true
vim.opt.splitbelow = true

-- Providers this config does not use.
vim.g.loaded_perl_provider = 0
vim.g.loaded_ruby_provider = 0

-- Short alias for the forced formatter. Saving still never formats.
vim.api.nvim_create_user_command("Format", function()
  LazyVim.format({ force = true })
end, { desc = "Format buffer" })

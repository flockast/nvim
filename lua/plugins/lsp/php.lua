-- PHP + Laravel/Blade.
-- No phpcs/php-cs-fixer: this config intentionally avoids PHP CLI tooling.
return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        intelephense = {
          settings = {
            intelephense = {
              files = { maxSize = 5000000 },
              format = { braces = "psr12" },
              telemetry = { enabled = false },
            },
          },
        },

        -- Framework-aware completions for Laravel projects (requires an artisan file).
        -- The server binary comes from Mason; project indexing uses PHP when available.
        laravel_lsp = {
          init_options = {
            phpEnvironment = "auto",
          },
        },
      },
    },
  },
}

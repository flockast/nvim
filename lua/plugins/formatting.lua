-- Formatting stays manual: <leader>cf or :LazyFormat.
-- Prettier is added by the formatting.prettier extra for JS/TS/Vue/SCSS/CSS/HTML/JSON/YAML.
return {
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        rust = { "rustfmt" },
      },
      -- Mason's prettier shim can exceed conform's 1s default on a cold node start.
      default_format_opts = { timeout_ms = 5000 },
    },
  },
}

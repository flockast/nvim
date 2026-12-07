-- Parsers for the languages used in this config.
-- LazyVim merges this list with its own defaults.
return {
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = {
        "bash",
        "blade",
        "css",
        "diff",
        "dockerfile",
        "gitcommit",
        "html",
        "javascript",
        "json",
        "lua",
        "markdown",
        "markdown_inline",
        "php",
        "php_only",
        "prisma",
        "proto",
        "query",
        "regex",
        "rust",
        "scss",
        "toml",
        "tsx",
        "typescript",
        "vim",
        "vimdoc",
        "vue",
        "yaml",
      },
    },
  },
}

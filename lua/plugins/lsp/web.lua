-- Frontend: TypeScript/React/Vue come from the lang.typescript and lang.vue extras.
-- This file only adds the web languages that LazyVim v16 has no extras for.
return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        -- CSS/LESS. SCSS is handled by somesass_ls below for better Sass support.
        cssls = {
          filetypes = { "css", "less" },
        },
        somesass_ls = {
          filetypes = { "scss", "sass" },
        },
        html = {},

        -- HTML/JSX/Vue/SCSS abbreviations.
        emmet_language_server = {},

        -- Starts only when a stylelint config exists in the project.
        stylelint_lsp = {
          settings = {
            stylelint = {
              validate = { "css", "postcss", "scss", "vue", "html" },
            },
          },
        },
      },
    },
  },
}

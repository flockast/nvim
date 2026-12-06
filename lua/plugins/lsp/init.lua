-- Shared LSP entry point.
-- lazy.nvim does not recurse into subdirectories without an init.lua,
-- so the language-specific files are imported explicitly here.
return {
  { import = "plugins.lsp.web" },
  { import = "plugins.lsp.php" },
}

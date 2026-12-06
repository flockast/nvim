-- Neotest adapters for the frontend and Rust.
-- PHP test adapters are intentionally omitted: no PHP CLI in this setup.
return {
  {
    "marilari88/neotest-vitest",
    dependencies = { "nvim-neotest/neotest" },
  },
  {
    "nvim-neotest/neotest-jest",
    dependencies = { "nvim-neotest/neotest" },
  },
  {
    "nvim-neotest/neotest",
    opts = {
      adapters = {
        ["neotest-vitest"] = {},
        ["neotest-jest"] = {},
      },
    },
  },
}

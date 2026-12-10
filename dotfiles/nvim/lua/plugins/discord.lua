return {
  "vyfor/cord.nvim",
  build = ":Cord update",
  event = "VeryLazy", -- Defers loading until after the UI renders
  opts = {
    -- Optional customizations
    display = {
      theme = "default",
      flavor = "dark",
    },
  },
}

return {
  -- Replace with your chosen theme plugin
  {
    "vague-theme/vague.nvim",
    lazy = false,
    priority = 1000,
    opts = { transparent_bg = true, transparent = true },
  },
  -- Tell LazyVim which colorscheme to activate
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "vague",
    },
  },
}

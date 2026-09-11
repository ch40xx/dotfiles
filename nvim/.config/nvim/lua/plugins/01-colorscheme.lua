-- lua/plugins/01-colorscheme.lua
-- Catppuccin Mocha, matching the tmux status bar theme (catppuccin/tmux).
return {
  {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000, -- load before anything else that might reference it
    opts = {
      flavour = "mocha",
      transparent_background = false,
      term_colors = true, -- keeps :terminal (and the Opencode terminal) in-palette
      integrations = {
        cmp = true,
        gitsigns = true,
        neotree = true,
        treesitter = true,
        notify = true,
        mini = true,
        which_key = true,
        native_lsp = { enabled = true },
        snacks = true, -- snacks.nvim powers the Opencode terminal + picker below
      },
    },
  },
  { "LazyVim/LazyVim", opts = { colorscheme = "catppuccin-mocha" } },
}

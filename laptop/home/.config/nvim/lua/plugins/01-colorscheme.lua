-- lua/plugins/01-colorscheme.lua
-- Catppuccin Mocha, matching the tmux status bar theme (catppuccin/tmux).
return {
  {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000, -- load before anything else that might reference it
    opts = {
      flavour = "mocha",
      -- Red-on-black base to match the desktop; syntax colours stay Catppuccin.
      color_overrides = {
        mocha = {
          base = "#0b0707", mantle = "#080505", crust = "#050303",
          surface0 = "#2a1110", surface1 = "#4a1a17", surface2 = "#64302c",
          overlay0 = "#94706c", overlay1 = "#a8847f", overlay2 = "#b59590",
          subtext0 = "#c2a8a5", subtext1 = "#d8c9c6", text = "#ede0de",
          mauve = "#f0524a", lavender = "#ff8a7e",
        },
      },
      transparent_background = false,
      term_colors = true, -- keeps :terminal (and the Claude terminal) in-palette
      integrations = {
        cmp = true,
        gitsigns = true,
        neotree = true,
        treesitter = true,
        notify = true,
        mini = true,
        which_key = true,
        native_lsp = { enabled = true },
        snacks = true, -- snacks.nvim powers the Claude terminal + picker below
      },
    },
  },
  { "LazyVim/LazyVim", opts = { colorscheme = "catppuccin-mocha" } },
}

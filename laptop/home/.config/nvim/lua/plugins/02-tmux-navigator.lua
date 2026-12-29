-- lua/plugins/02-tmux-navigator.lua
--
-- Neovim-side half of seamless Neovim<->tmux navigation. The tmux-side half
-- lives in tmux.conf (the is_vim conditional bindings). Together, C-h/j/k/l
-- move between splits and panes identically whether the cursor is currently
-- "inside" Neovim or in a plain tmux pane next to it.
--
-- This intentionally overrides LazyVim's default <C-h/j/k/l> window-nav
-- keymaps (which only know about Neovim splits) — that's the point.
return {
  {
    "christoomey/vim-tmux-navigator",
    lazy = false, -- must load eagerly; it needs to see tmux env vars at startup
    cmd = {
      "TmuxNavigateLeft",
      "TmuxNavigateDown",
      "TmuxNavigateUp",
      "TmuxNavigateRight",
      "TmuxNavigatePrevious",
      "TmuxNavigatorProcessList",
    },
    keys = {
      { "<c-h>", "<cmd>TmuxNavigateLeft<cr>", desc = "Navigate left (tmux-aware)" },
      { "<c-j>", "<cmd>TmuxNavigateDown<cr>", desc = "Navigate down (tmux-aware)" },
      { "<c-k>", "<cmd>TmuxNavigateUp<cr>", desc = "Navigate up (tmux-aware)" },
      { "<c-l>", "<cmd>TmuxNavigateRight<cr>", desc = "Navigate right (tmux-aware)" },
      { "<c-\\>", "<cmd>TmuxNavigatePrevious<cr>", desc = "Navigate to previous pane" },
    },
  },
}

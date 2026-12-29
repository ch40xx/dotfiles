-- lua/plugins/04-yazi.lua
--
-- In-editor Yazi (mikavilpas/yazi.nvim), complementing — not replacing —
-- the persistent tmux popup (prefix+y). Use this when you want to pick a
-- file relative to your current buffer without leaving Neovim's tmux pane;
-- use the tmux popup when you want Yazi as a standing background file
-- manager across your whole project.
return {
  {
    "mikavilpas/yazi.nvim",
    event = "VeryLazy",
    dependencies = { "folke/snacks.nvim" },
    keys = {
      { "<leader>-", "<cmd>Yazi<cr>", desc = "Open yazi at current file" },
      { "<leader>cw", "<cmd>Yazi cwd<cr>", desc = "Open yazi in cwd" },
    },
    opts = {
      open_for_directories = true, -- `nvim some/dir` opens yazi instead of netrw
      keymaps = { show_help = "<f1>" },
    },
  },
}

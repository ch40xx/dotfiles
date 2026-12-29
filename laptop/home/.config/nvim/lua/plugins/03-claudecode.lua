-- Claude Code <-> Neovim. A Claude running in another tmux window (dive) connects
-- with `claude --ide` or /ide; otherwise these keys open one inside Neovim.
return {
  {
    "coder/claudecode.nvim",
    dependencies = { "folke/snacks.nvim" },
    event = "VeryLazy",
    opts = {
      terminal = { split_width_percentage = 0.40 },
      diff_opts = { keep_terminal_focus = true }, -- review diffs without losing the prompt
    },
    keys = {
      { "<leader>a", "", desc = "+ai", mode = { "n", "x" } },
      { "<leader>aa", "<cmd>ClaudeCodeSend<cr>", mode = "x", desc = "Claude: send selection" },
      { "<leader>af", "<cmd>ClaudeCodeAdd %<cr>", desc = "Claude: add current file" },
      { "<leader>at", "<cmd>ClaudeCode<cr>", desc = "Claude: toggle embedded terminal" },
      { "<leader>ar", "<cmd>ClaudeCode --resume<cr>", desc = "Claude: resume a session" },
      { "<leader>ay", "<cmd>ClaudeCodeDiffAccept<cr>", desc = "Claude: accept diff" },
      { "<leader>an", "<cmd>ClaudeCodeDiffDeny<cr>", desc = "Claude: reject diff" },
    },
    init = function()
      -- Pick up files Claude changes on disk.
      vim.opt.autoread = true
      vim.api.nvim_create_autocmd({ "FocusGained", "BufEnter" }, {
        command = "if mode() != 'c' | checktime | endif",
      })
    end,
  },
}

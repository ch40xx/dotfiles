-- the extra in lazy.lua gives the keys; this only tunes behaviour
return {
  {
    "coder/claudecode.nvim",
    opts = {
      terminal = { split_width_percentage = 0.40 },
      -- review diffs without losing the prompt
      diff_opts = { keep_terminal_focus = true },
    },
  },
}

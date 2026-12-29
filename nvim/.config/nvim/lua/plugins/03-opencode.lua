-- lua/plugins/03-opencode.lua
--
-- Neovim <-> Opencode integration via NickvanDyke/opencode.nvim.
--
-- WHY this plugin specifically: unlike a tmux-send-keys hack, it talks to
-- Opencode's actual HTTP/SSE server, and — critically — it *auto-discovers
-- any Opencode instance already running in Neovim's cwd*. That means the
-- project-scoped Opencode session you already have running in a persistent
-- tmux popup (prefix+o, see tmux.conf / popup.sh) is the SAME instance this
-- plugin attaches to. You get one project-aware Opencode conversation,
-- viewable full-screen in the tmux popup OR fed context/questions directly
-- from Neovim — not two disconnected AI sessions to keep in sync.
--
-- If no running instance is found, it falls back to spawning an embedded
-- one inside a snacks.nvim terminal split (useful on a fresh project before
-- you've opened the tmux popup yet).
return {
  {
    "NickvanDyke/opencode.nvim",
    -- off: claudecode extra owns <leader>a now; opencode still lives in tmux prefix+o
    enabled = false,
    dependencies = {
      -- snacks.nvim ships with LazyVim already; `input` + `terminal` are the
      -- pieces opencode.nvim borrows for its prompt UI and embedded fallback.
      { "folke/snacks.nvim", opts = { input = {}, terminal = {} } },
    },
    ---@type opencode.Opts
    opts = {
      -- Left at defaults: auto-discovery by cwd handles the common case.
    },
    keys = {
      -- Ask about the current line or visual selection — the bread-and-
      -- butter "explain/fix this" binding. Works in normal and visual mode.
      {
        "<leader>aa",
        function()
          require("opencode").ask("@this: ", { submit = true })
        end,
        mode = { "n", "x" },
        desc = "Opencode: ask about selection/line",
      },
      -- Send the whole current file as context, cursor left in the prompt
      -- so you can type what you actually want done with it.
      {
        "<leader>af",
        function()
          require("opencode").prompt("@buffer ")
        end,
        desc = "Opencode: add current file as context",
      },
      -- Send LSP diagnostics for the current file — the "why is this red"
      -- button. Pairs well with :Trouble for triage before sending.
      {
        "<leader>ad",
        function()
          require("opencode").prompt("Fix @diagnostics", { submit = true })
        end,
        desc = "Opencode: fix diagnostics in this file",
      },
      -- Command palette: browse everything the plugin can do (context
      -- items, session commands, prompt library) via snacks.picker.
      {
        "<leader>as",
        function()
          require("opencode").select()
        end,
        mode = { "n", "x" },
        desc = "Opencode: command palette",
      },
      -- Toggle the embedded terminal (only relevant if you're not already
      -- looking at the tmux popup instance).
      {
        "<leader>at",
        function()
          require("opencode").toggle()
        end,
        desc = "Opencode: toggle embedded terminal",
      },
      -- Jump straight to the SAME instance in its full-screen tmux popup,
      -- without leaving your tmux session. Handy when you want the roomier
      -- view after starting a quick question from inside Neovim.
      {
        "<leader>aO",
        function()
          vim.fn.jobstart(
            "tmux display-popup -E -w 92% -h 92% "
              .. "'tmux attach-session -t pop-opencode-"
              .. vim.fn.fnamemodify(vim.fn.getcwd(), ":t"):gsub("[^%w_-]", "_")
              .. "'",
            { detach = true }
          )
        end,
        desc = "Opencode: open full-screen tmux popup",
      },
    },
    config = function(_, opts)
      vim.g.opencode_opts = opts
      -- Required so Neovim picks up file changes Opencode makes on disk
      -- (e.g. from the tmux popup instance) without manual :checktime.
      vim.opt.autoread = true
      vim.api.nvim_create_autocmd({ "FocusGained", "BufEnter" }, {
        command = "if mode() != 'c' | checktime | endif",
      })
    end,
  },
}

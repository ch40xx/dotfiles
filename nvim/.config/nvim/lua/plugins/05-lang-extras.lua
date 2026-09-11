-- lua/plugins/05-lang-extras.lua
--
-- Enables LazyVim's official language extras. This is the same thing
-- `:LazyExtras` does interactively (it just writes these import lines into
-- lazyvim.json) — doing it as a plugin file instead keeps it versionable
-- and readable alongside the rest of your config, which fits a spec-driven
-- workflow better than a JSON file lazy.nvim edits for you.
--
-- Covers: Rust (+debugging), Svelte & SvelteKit, TypeScript (SvelteKit's
-- generated types need this too), and Typst. Tauri itself isn't a separate
-- extra — a Tauri project is just a Rust crate (src-tauri/) next to a
-- Svelte/TS frontend, so Rust + Svelte + TypeScript already cover it.
return {
  -- Mason will auto-install rust-analyzer, codelldb, svelte-language-server,
  -- vtsls, and tinymist (Typst LSP) the first time you open a matching
  -- filetype. Force them up front instead, so a fresh CachyOS install
  -- doesn't stall on first-open installs mid-task.
  {
    "mason-org/mason.nvim",
    opts = function(_, opts)
      vim.list_extend(opts.ensure_installed or {}, {
        "rust-analyzer",
        "codelldb",
        "svelte-language-server",
        "vtsls",
        "tinymist",
      })
    end,
  },

  -- Treesitter parsers for everything above. LazyVim's extras normally
  -- pull most of these in already; listed explicitly so nothing is left to
  -- "it happened to already be installed."
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      vim.list_extend(opts.ensure_installed or {}, {
        "rust",
        "svelte",
        "typescript",
        "tsx",
        "toml", -- Cargo.toml
        "typst",
      })
    end,
  },
}

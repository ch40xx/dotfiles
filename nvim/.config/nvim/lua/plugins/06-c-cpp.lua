-- lua/plugins/06-c-cpp.lua
--
-- C/C++ via LazyVim's official clangd extra. It auto-attaches on
-- c/cpp/objc/objcpp/cuda/proto filetypes, and its root-detection already
-- looks for compile_commands.json, compile_flags.txt, meson.build,
-- CMake's build.ninja, etc. — so it plays fine alongside the Rust/Tauri
-- setup in 05-lang-extras.lua without any project needing special-casing.

-- DAP launch config for C/C++, reusing the `codelldb` adapter that
-- mason-nvim-dap already registers (it's part of dap.core, and "codelldb"
-- is in Mason's ensure_installed via 05-lang-extras.lua for Rust).
--
-- This is deliberately a plain autocmd, NOT a second plugin spec for
-- "mfussenegger/nvim-dap" with its own `config = function() ... end`.
-- lazy.nvim only keeps the LAST `config` function when a plugin is
-- declared across multiple spec files — redeclaring it here would
-- silently replace dap.core's own setup (breakpoint signs, dap-ui wiring)
-- rather than adding to it. Waiting for VeryLazy and reaching into
-- `dap.configurations` directly sidesteps that entirely.
vim.api.nvim_create_autocmd("User", {
  pattern = "VeryLazy",
  callback = function()
    local ok, dap = pcall(require, "dap")
    if not ok then
      return
    end
    for _, lang in ipairs({ "c", "cpp" }) do
      dap.configurations[lang] = {
        {
          name = "Launch executable (codelldb)",
          type = "codelldb",
          request = "launch",
          program = function()
            return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
          end,
          cwd = "${workspaceFolder}",
          stopOnEntry = false,
          args = {},
        },
      }
    end
  end,
})

return {
  {
    "mason-org/mason.nvim",
    opts = function(_, opts)
      vim.list_extend(opts.ensure_installed or {}, { "clangd", "clang-format" })
    end,
  },

  -- The clangd extra only ensures the "cpp" treesitter parser; add "c"
  -- explicitly since plain-C projects are just as likely here.
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      vim.list_extend(opts.ensure_installed or {}, { "c" })
    end,
  },
}

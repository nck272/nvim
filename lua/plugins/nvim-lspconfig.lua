local lsp = require("custom.lsp")

return {
  {
    "neovim/nvim-lspconfig",
    event = "LazyFile",
    dependencies = {
      "mason.nvim",
      { "mason-org/mason-lspconfig.nvim", config = function() end },
      {
        "dmmulroy/tsc.nvim",
        config = function()
          require("tsc").setup({
            run_as_monorepo = true,
          })
        end,
      },
      {
        "pmizio/typescript-tools.nvim",
        dependencies = { "nvim-lua/plenary.nvim", "neovim/nvim-lspconfig" },
      },
      "b0o/SchemaStore.nvim",
    },
    opts_extend = { "servers.*.keys" },
    opts = function()
      local ret = {
        servers = {
          ["*"] = {
            capabilities = {
              workspace = {
                fileOperations = {
                  didRename = true,
                  willRename = true,
                },
              },
            },
            keys = lsp.keys,
          },
          bashls = {},
          biome = {},
          cssls = {},
          eslint = {
            autostart = false,
            cmd = { "vscode-eslint-language-server", "--stdio", "--max-old-space-size=12288" },
            settings = { format = false },
          },
          lua_ls = {
            settings = {
              Lua = {
                runtime = { version = "LuaJIT" },
                workspace = {
                  checkThirdParty = false,
                },
                telemetry = { enabled = false },
              },
            },
          },
          html = {},
          jsonls = {},
          oxlint = { root_markers = { ".oxlintrc.json" } },
          sqls = {},
          tailwindcss = {
            filetypes = { "typescriptreact", "javascriptreact", "html", "svelte", "astro" },
          },
          rust_analyzer = {
            settings = {
              ["rust-analyzer"] = {
                check = { command = "clippy", features = "all" },
              },
            },
          },
        },
        setup = {},
      }
      return ret
    end,
    config = vim.schedule_wrap(function(_, opts)
      lsp.setup(opts)
    end),
  },
}

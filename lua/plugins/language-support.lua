return {
  -- Ensure LSPs and tools are installed
  {
    "williamboman/mason.nvim",
    opts = {
      ensure_installed = {
        -- Go
        "gopls",
        "goimports",
        "gofumpt",
        "golangci-lint",
        "delve",

        -- JavaScript/TypeScript
        "typescript-language-server",
        "eslint-lsp",
        "prettier",

        -- Python
        "pyright",
        "black",
        "isort",
        "ruff",

        -- Rust
        "rust-analyzer",

        -- Additional languages
        "sqlls",
        "sql-formatter",
        "html-lsp",
        "css-lsp",
        "emmet-ls",
        "buf",
        "protolint",

        -- Zig
        "zls",
      },
    },
  },

  -- Tree-sitter language support
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = {
        "go",
        "gomod",
        "gowork",
        "typescript",
        "javascript",
        "tsx",
        "python",
        "rust",
        "sql",
        "proto",
        "html",
        "css",
        "scss",
        "json",
        "yaml",
        "toml",
        "lua",
        "vim",
        "bash",
        "zig", -- added zig
      },
    },
  },

  -- LSP server configuration
  {
    "neovim/nvim-lspconfig",
    opts = {
      inlay_hints = { enabled = false },
      diagnostics = {
        update_in_insert = false,
        virtual_text = false,
        severity_sort = true,
      },
      servers = {
        -- Go
        gopls = {
          root_dir = require("lspconfig.util").root_pattern("go.work", "go.mod", ".git"),
          settings = {
            gopls = {
              analyses = {
                unusedparams = true,
                shadow = true,
              },
              staticcheck = false,
              gofumpt = false,
              usePlaceholders = true,
              completeUnimported = true,
              directoryFilters = { "-bazel-bin", "-bazel-out", "-node_modules" },
            },
          },
        },

        -- TypeScript / JS
        tsserver = {},

        -- Python
        pyright = {},

        -- Rust
        rust_analyzer = {},

        -- SQL
        sqlls = {},

        -- HTML
        html = {
          filetypes = { "html", "templ" },
        },

        -- CSS
        cssls = {
          filetypes = { "css", "scss", "less" },
        },

        -- Emmet
        emmet_ls = {
          filetypes = {
            "html",
            "css",
            "scss",
            "javascript",
            "javascriptreact",
            "typescript",
            "typescriptreact",
          },
        },

        -- Protobuf
        bufls = {
          filetypes = { "proto" },
        },

        -- Zig
        zls = {
          settings = {
            zls = {
              zig_exe_path = "/opt/homebrew/opt/zigup/bin/zig",
              enable_inlay_hints = true,
              enable_snippets = true,
              warn_style = true,
            },
          },
        },
      },
    },
  },

  -- Formatter config
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        go = { "goimports", "gofumpt" },
        sql = { "sql_formatter" },
        html = { "prettier" },
        css = { "prettier" },
        scss = { "prettier" },
        javascript = { "prettier" },
        typescript = { "prettier" },
        json = { "prettier" },
        yaml = { "prettier" },
        python = { "black", "isort" },
        proto = { "buf" },
      },
    },
  },
}

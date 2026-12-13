return {
  {
    "stevearc/conform.nvim",
    opts = {
      default_format_opts = {
        timeout_ms = 3000,
        lsp_format = "fallback",
      },
      formatters_by_ft = {
        lua = { "stylua" },

        go = { "goimports", "gofumpt" },
        python = { "ruff_format" },
        rust = { "rustfmt" },

        sql = { "sqlfluff" },
        mysql = { "sqlfluff" },
        plsql = { "sqlfluff" },

        php = { "php_cs_fixer" },

        sh = { "shfmt" },
        bash = { "shfmt" },
        zsh = { "shfmt" },
        fish = { "fish_indent" },

        c = { "clang_format" },
        cpp = { "clang_format" },
        objc = { "clang_format" },
        cuda = { "clang_format" },

        java = { "google-java-format" },
        kotlin = { "ktlint" },
        swift = { "swift" },
        cs = { "csharpier" },
        dart = { "dart_format" },

        ruby = { "rubocop" },
        elixir = { "mix" },
        zig = { "zigfmt" },
        nix = { "nixfmt" },

        terraform = { "terraform_fmt" },
        tf = { "terraform_fmt" },
        hcl = { "terraform_fmt" },

        toml = { "taplo" },
        xml = { "xmllint" },

        prisma = { "injected" },
      },
    },
    keys = {
      {
        "<leader>f",
        function()
          require("conform").format({
            async = true,
            lsp_format = "fallback",
          })
        end,
        mode = { "n", "v" },
        desc = "Format buffer",
      },
    },
  },
}

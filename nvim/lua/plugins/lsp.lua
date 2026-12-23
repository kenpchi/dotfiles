return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      inlay_hints = {
        enabled = false,
      },
      servers = {
        ts_ls = {
          enabled = false,
        },
        gopls = {
          settings = {
            gopls = {
              gofumpt = true,
              analyses = {
                unusedparams = true,
                shadow = true,
              },
              staticcheck = true,
              hints = {
                assignVariableTypes = true,
                compositeLiteralFields = true,
                compositeLiteralTypes = true,
                constantValues = true,
                functionTypeParameters = true,
                parameterNames = true,
                rangeVariableTypes = true,
              },
            },
          },
        },
        eslint = {
          settings = {
            workingDirectories = {
              mode = "auto",
            },
          },
        },
        html = {},
        cssls = {},
        jsonls = {
          settings = {
            json = {
              validate = {
                enable = true,
              },
            },
          },
        },
        emmet_ls = {
          filetypes = {
            "html",
            "javascriptreact",
            "typescriptreact",
          },
        },
      },
    },
  },
}

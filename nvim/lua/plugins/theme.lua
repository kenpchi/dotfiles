return {
  {
    "catppuccin/nvim",
    name = "catppuccin",
    lazy = false,
    priority = 1000,
    opts = {},
  },
  {
    "rebelot/kanagawa.nvim",
    lazy = false,
    priority = 1000,
    opts = {},
  },
  {
    "rose-pine/neovim",
    name = "rose-pine",
    lazy = false,
    priority = 1000,
    opts = {},
  },
  {
    "EdenEast/nightfox.nvim",
    lazy = false,
    priority = 1000,
    opts = {},
  },
  {
    "ellisonleao/gruvbox.nvim",
    lazy = false,
    priority = 1000,
    opts = {
      contrast = "soft",
      italic = {
        comments = false,
        strings = false,
        emphasis = true,
        operators = false,
        folds = true,
      },
    },
  },
  {
    "sainnhe/gruvbox-material",
    lazy = false,
    priority = 1000,
  },
  {
    "projekt0n/github-nvim-theme",
    name = "github-theme",
    lazy = false,
    priority = 1000,
    opts = {},
  },
  {
    "sainnhe/everforest",
    lazy = false,
    priority = 1000,
  },
  {
    "scottmckendry/cyberdream.nvim",
    lazy = false,
    priority = 1000,
    opts = {},
  },
  {
    "Mofiqul/vscode.nvim",
    lazy = false,
    priority = 1000,
    opts = {},
  },
  {
    "olimorris/onedarkpro.nvim",
    lazy = false,
    priority = 1000,
    opts = {},
  },
  {
    "Mofiqul/dracula.nvim",
    lazy = false,
    priority = 1000,
    opts = {},
  },
  {
    "shaunsingh/nord.nvim",
    lazy = false,
    priority = 1000,
  },
  {
    "craftzdog/solarized-osaka.nvim",
    lazy = false,
    priority = 1000,
    opts = {},
  },
  {
    "marko-cerovac/material.nvim",
    lazy = false,
    priority = 1000,
    opts = {},
  },
  {
    "nyoom-engineering/oxocarbon.nvim",
    lazy = false,
    priority = 1000,
    build = false,
  },
  {
    "sainnhe/sonokai",
    lazy = false,
    priority = 1000,
  },
  {
    "AlexvZyl/nordic.nvim",
    lazy = false,
    priority = 1000,
    opts = {},
  },
  {
    "bluz71/vim-moonfly-colors",
    lazy = false,
    priority = 1000,
  },
  {
    "savq/melange-nvim",
    lazy = false,
    priority = 1000,
  },
  {
    "tiagovla/tokyodark.nvim",
    lazy = false,
    priority = 1000,
    opts = {},
  },
  {
    "ribru17/bamboo.nvim",
    lazy = false,
    priority = 1000,
    opts = {},
  },
  {
    "sainnhe/edge",
    lazy = false,
    priority = 1000,
  },
  {
    "zaldih/themery.nvim",
    lazy = false,
    priority = 900,
    config = function()
      local themery = require("themery")
      local themes = vim.fn.getcompletion("", "color")

      themery.setup({
        themes = themes,
        livePreview = true,
      })

      local function search_themes()
        Snacks.picker.colorschemes({
          confirm = function(picker, item)
            picker:close()

            if not item then
              return
            end

            picker.preview.state.colorscheme = nil

            vim.schedule(function()
              themery.setThemeByName(item.text, true)
            end)
          end,
        })
      end

      vim.api.nvim_create_user_command("ThemeSearch", search_themes, {})
    end,
    keys = {
      {
        "<leader>uT",
        "<cmd>ThemeSearch<cr>",
        desc = "Search themes",
      },
      {
        "<leader>uL",
        function()
          local themery = require("themery")

          if vim.o.background == "light" then
            vim.o.background = "dark"
            themery.setThemeByName("gruvbox", true)
          else
            themery.setThemeByName("github_light", true)
          end
        end,
        desc = "Toggle light/dark theme",
      },
    },
  },
}

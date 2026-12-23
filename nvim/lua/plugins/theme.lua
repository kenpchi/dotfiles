local themes = {
  "gruvbox",
  "gruvbox-material",
  "catppuccin-mocha",
  "catppuccin-macchiato",
  "catppuccin-frappe",
  "catppuccin-latte",
  "kanagawa-wave",
  "kanagawa-dragon",
  "kanagawa-lotus",
  "rose-pine-main",
  "rose-pine-moon",
  "rose-pine-dawn",
  "nightfox",
  "duskfox",
  "nordfox",
  "terafox",
  "carbonfox",
  "dayfox",
  "dawnfox",
  "github_dark",
  "github_dark_dimmed",
  "github_light",
  "everforest",
  "cyberdream",
  "vscode",
  "onedark",
  "onedark_vivid",
  "dracula",
  "nord",
  "solarized-osaka",
  "material",
  "oxocarbon",
  "sonokai",
  "nordic",
  "moonfly",
  "melange",
  "tokyodark",
  "bamboo",
  "edge",
  "tokyonight-night",
  "tokyonight-storm",
  "tokyonight-moon",
  "tokyonight-day",
}

local function search_themes()
  Snacks.picker.colorschemes({
    layout = {
      preset = "vertical",
    },
    confirm = function(picker, item)
      picker:close()

      if not item then
        return
      end

      if picker.preview then
        picker.preview.state.colorscheme = nil
      end

      vim.schedule(function()
        local ok, err = pcall(require("themery").setThemeByName, item.text, true)

        if not ok then
          vim.notify("Failed to apply theme: " .. tostring(err), vim.log.levels.ERROR)
        end
      end)
    end,
  })
end

return {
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
    "catppuccin/nvim",
    name = "catppuccin",
    lazy = true,
    opts = {},
  },
  {
    "rebelot/kanagawa.nvim",
    lazy = true,
    opts = {},
  },
  {
    "rose-pine/neovim",
    name = "rose-pine",
    lazy = true,
    opts = {},
  },
  {
    "EdenEast/nightfox.nvim",
    lazy = true,
    opts = {},
  },
  {
    "sainnhe/gruvbox-material",
    lazy = true,
  },
  {
    "projekt0n/github-nvim-theme",
    name = "github-theme",
    lazy = true,
    opts = {},
  },
  {
    "sainnhe/everforest",
    lazy = true,
  },
  {
    "scottmckendry/cyberdream.nvim",
    lazy = true,
    opts = {},
  },
  {
    "Mofiqul/vscode.nvim",
    lazy = true,
    opts = {},
  },
  {
    "olimorris/onedarkpro.nvim",
    lazy = true,
    opts = {},
  },
  {
    "Mofiqul/dracula.nvim",
    lazy = true,
    opts = {},
  },
  {
    "shaunsingh/nord.nvim",
    lazy = true,
  },
  {
    "craftzdog/solarized-osaka.nvim",
    lazy = true,
    opts = {},
  },
  {
    "marko-cerovac/material.nvim",
    lazy = true,
    opts = {},
  },
  {
    "nyoom-engineering/oxocarbon.nvim",
    lazy = true,
    build = false,
  },
  {
    "sainnhe/sonokai",
    lazy = true,
  },
  {
    "AlexvZyl/nordic.nvim",
    lazy = true,
    opts = {},
  },
  {
    "bluz71/vim-moonfly-colors",
    lazy = true,
  },
  {
    "savq/melange-nvim",
    lazy = true,
  },
  {
    "tiagovla/tokyodark.nvim",
    lazy = true,
    opts = {},
  },
  {
    "ribru17/bamboo.nvim",
    lazy = true,
    opts = {},
  },
  {
    "sainnhe/edge",
    lazy = true,
  },
  {
    "zaldih/themery.nvim",
    lazy = false,
    priority = 900,
    config = function()
      require("themery").setup({
        themes = themes,
        livePreview = true,
      })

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
          local target = vim.o.background == "light" and "gruvbox" or "github_light"

          themery.setThemeByName(target, true)
        end,
        desc = "Toggle light/dark theme",
      },
    },
  },
}

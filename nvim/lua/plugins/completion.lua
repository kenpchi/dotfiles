return {
  {
    "saghen/blink.cmp",
    version = "1.*",
    dependencies = { "rafamadriz/friendly-snippets" },
    opts = {
      keymap = {
        preset = "super-tab",
        ["<C-j>"] = { "select_next", "fallback" },
        ["<C-k>"] = { "select_prev", "fallback" },
        ["<C-y>"] = { "select_and_accept", "fallback" },
        ["<CR>"] = { "fallback" },
      },
      appearance = {
        nerd_font_variant = "mono",
      },
      completion = {
        keyword = {
          range = "full",
        },
        list = {
          selection = {
            preselect = function()
              return not require("blink.cmp").snippet_active({ direction = 1 })
            end,
            auto_insert = false,
          },
        },
        menu = {
          auto_show = true,
          min_width = 22,
          max_height = 10,
          border = "rounded",
          scrollbar = false,
          draw = {
            padding = 1,
            gap = 1,
            columns = {
              { "kind_icon" },
              { "label", "label_description", gap = 1 },
            },
            components = {
              label = {
                width = { max = 45 },
              },
              label_description = {
                width = { max = 20 },
              },
            },
          },
        },
        documentation = {
          auto_show = true,
          auto_show_delay_ms = 300,
          window = {
            border = "rounded",
            max_width = 60,
            max_height = 18,
          },
        },
        ghost_text = {
          enabled = false,
        },
      },
      sources = {
        default = { "lsp", "path", "snippets", "buffer" },
        providers = {
          lsp = {
            score_offset = 8,
          },
          snippets = {
            score_offset = 0,
          },
          buffer = {
            score_offset = -5,
          },
        },
      },
      signature = {
        enabled = false,
      },
    },
  },
}

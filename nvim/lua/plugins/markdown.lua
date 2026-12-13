return {
  {
    "MeanderingProgrammer/render-markdown.nvim",
    ft = { "markdown", "markdown.mdx" },
    dependencies = {
      "nvim-treesitter/nvim-treesitter",
      "nvim-tree/nvim-web-devicons",
    },
    opts = {
      enabled = true,
      render_modes = { "n", "c" },
      debounce = 100,
      max_file_size = 10.0,
      anti_conceal = {
        enabled = true,
      },
      heading = {
        enabled = true,
        sign = false,
        position = "inline",
        width = "block",
        icons = { "# ", "## ", "### ", "#### ", "##### ", "###### " },
        backgrounds = {},
        foregrounds = {
          "RenderMarkdownH1",
          "RenderMarkdownH2",
          "RenderMarkdownH3",
          "RenderMarkdownH4",
          "RenderMarkdownH5",
          "RenderMarkdownH6",
        },
      },
      code = {
        enabled = true,
        sign = false,
        style = "full",
        width = "block",
        border = "none",
        language = true,
        language_icon = false,
        language_name = true,
        left_pad = 2,
        right_pad = 2,
      },
      pipe_table = {
        enabled = true,
        preset = "none",
        cell = "padded",
        wrap = true,
      },
      bullet = {
        enabled = true,
        icons = { "•", "•", "•" },
        right_pad = 1,
      },
      checkbox = {
        enabled = true,
        unchecked = {
          icon = "☐ ",
          highlight = "RenderMarkdownUnchecked",
        },
        checked = {
          icon = "☑ ",
          highlight = "RenderMarkdownChecked",
        },
      },
      quote = {
        enabled = true,
        repeat_linebreak = false,
      },
    },
    keys = {
      {
        "<leader>mp",
        "<cmd>RenderMarkdown toggle<cr>",
        desc = "Toggle Markdown rendering",
        ft = "markdown",
      },
    },
  },
}

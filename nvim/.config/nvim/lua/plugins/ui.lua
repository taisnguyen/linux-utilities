return {
  -- Dark colorscheme resembling the screenshot
  {
    "navarasu/onedark.nvim",
    lazy = false,
    priority = 1002,

    config = function()
      require("onedark").setup({
        style = "darker",
        transparent = false,
        term_colors = true,
        ending_tildes = false,
      })

      require("onedark").load()
    end,
  },

  -- File and language icons
  {
    "nvim-tree/nvim-web-devicons",
    lazy = true,
  },

  -- Open files across the top
  {
    "akinsho/bufferline.nvim",
    version = "*",
    event = "VeryLazy",

    dependencies = {
      "nvim-tree/nvim-web-devicons",
    },

    opts = {
      options = {
        mode = "buffers",
        separator_style = "thin",

        show_buffer_close_icons = true,
        show_close_icon = true,
        always_show_bufferline = true,

        diagnostics = "nvim_lsp",

        offsets = {
          {
            filetype = "neo-tree",
            text = "Files",
            text_align = "center",
            separator = true,
          },
        },
      },
    },

    keys = {
      {
        "[b",
        "<cmd>BufferLineCyclePrev<cr>",
        desc = "Previous buffer",
      },
      {
        "]b",
        "<cmd>BufferLineCycleNext<cr>",
        desc = "Next buffer",
      },
      {
        "<leader>bd",
        "<cmd>bdelete<cr>",
        desc = "Close buffer",
      },
    },
  },

  -- Simple statusline at the bottom
  {
    "nvim-lualine/lualine.nvim",
    dependencies = {
      "nvim-tree/nvim-web-devicons",
    },

    opts = function(_, opts)
      opts = opts or {}

      opts.options = opts.options or {}
      opts.options.theme = "auto"
      opts.options.globalstatus = true

      opts.sections = {
        lualine_a = { "mode" },
        lualine_b = { "branch", "diff", "diagnostics" },
        lualine_c = { "filename" },
        lualine_x = { "encoding", "fileformat", "filetype" },
        lualine_y = { "progress" },
        lualine_z = { "location" },
      }

      return opts
    end,
  },  
}

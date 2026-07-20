return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "master",
    lazy = false,
    build = ":TSUpdate",

    config = function()
      require("nvim-treesitter.configs").setup({
        ensure_installed = {
          "lua",
          "vim",
          "vimdoc",
          "bash",
          "python",
          "cpp",
          "markdown",
          "markdown_inline",
          "bibtex",
        },

        highlight = {
          enable = true,
        },

        indent = {
          enable = true,
          disable = { "latex" },
        },
      })
    end,
  },
}

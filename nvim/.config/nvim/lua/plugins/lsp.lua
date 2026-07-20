return {
  {
    "neovim/nvim-lspconfig",
    dependencies = {
      "mason-org/mason.nvim",
    },

    config = function()
      vim.lsp.config("texlab", {
        settings = {
          texlab = {
            -- VimTeX will handle compilation instead.
            build = {
              onSave = false,
            },
          },
        },
      })

      vim.lsp.enable("texlab")
    end,
  },
}

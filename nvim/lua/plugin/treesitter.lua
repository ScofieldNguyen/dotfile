return {
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    opts = {
      ensure_installed = {
        "lua",
        "vim",
        "vimdoc",
        "ruby",
        "javascript",
        "typescript",
        "python",
        "go",
        "tsx",
        "jsx",
        "json",
        "html",
        "css",
        "markdown",
        "markdown_inline",
      },
      highlight = {
        enable = true,
      },
    },
    config = function(_, opts)
      require("nvim-treesitter").setup(opts)

      -- Map js filetype to use jsx parser for proper JSX highlighting
      vim.treesitter.language.register("javascript", "javascriptreact")
    end,
  },
}

return {
  {
    "Exafunction/codeium.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "hrsh7th/nvim-cmp",
    },
    event = "BufEnter",
    config = function()
      require("codeium").setup({
        enable_cmp_source = false,
        -- Enable virtual text suggestions
        enable_chat = false,
        virtual_text = {
          enabled = true,
          key_bindings = {
            accept = "<Right>",
          },
        },
      })
    end,
  },
}

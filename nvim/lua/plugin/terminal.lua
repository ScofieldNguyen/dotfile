return {
  {
    "akinsho/toggleterm.nvim",
    version = "*",
    config = function()
      require("toggleterm").setup({
        hide_numbers = true,
        shade_terminals = true,
        shading_factor = 2,
        start_in_insert = true,
        insert_mappings = true,
        terminal_mappings = true,
        persist_size = true,
        persist_mode = true,
        shell = vim.o.shell,
      })

      -- Persistent vertical terminal for Claude Code (ID: 1)
      local Terminal = require("toggleterm.terminal").Terminal
      local claude_terminal = Terminal:new({
        direction = "vertical",
        size = function(term)
          return math.floor(vim.o.columns * 0.3)
        end,
        on_open = function(term)
          vim.cmd("startinsert!")
          vim.cmd("vertical resize " .. math.floor(vim.o.columns * 0.3))
        end,
        close_on_exit = false,
      })

      -- Floating terminal for general use (ID: 2)
      local float_terminal = Terminal:new({
        direction = "float",
        float_opts = {
          border = "curved",
          winblend = 0,
        },
        on_open = function(term)
          vim.cmd("startinsert!")
        end,
      })

      function _claude_toggle()
        claude_terminal:toggle()
      end

      function _float_toggle()
        float_terminal:toggle()
      end
    end,
  },
}

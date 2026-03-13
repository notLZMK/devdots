return {
    {
      'stevearc/oil.nvim',
      lazy = false,
      dependencies = {
          {
              "nvim-mini/mini.icons", opts = {}
          }
      },
      config = function()
          require("setup.oil")
      end,
    }
}


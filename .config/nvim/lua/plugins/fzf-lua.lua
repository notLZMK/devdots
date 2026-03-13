return {
    {
      "ibhagwan/fzf-lua",
      dependencies = { "nvim-mini/mini.icons" },
      config = function()
          require("setup.fzf-lua")
      end,
    }
}


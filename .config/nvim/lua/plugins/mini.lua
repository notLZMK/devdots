return {
    {
        "nvim-mini/mini.nvim",
        event = "VeryLazy",
        version = '*',
        config = function()
            require("setup.mini")
        end,
    }
}


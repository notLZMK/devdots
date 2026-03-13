local colorscheme = "gruvbox-material"

return {
    {
      "oskarnurm/koda.nvim",
      lazy = false,
      priority = 1000,
      enabled = colorscheme:match("koda"),
      config = function()
        -- require("koda").setup({ transparent = true })
        vim.cmd("colorscheme " .. colorscheme)
      end,
    },
    {
      'sainnhe/gruvbox-material',
      lazy = false,
      priority = 1000,
      enabled = colorscheme == "gruvbox-material",
      config = function()
        vim.opt.background = "dark"
        vim.g.gruvbox_material_enable_italic = true
        vim.g.gruvbox_material_backgroud = "hard"
        vim.g.gruvbox_material_better_performance = 1

        vim.cmd("colorscheme gruvbox-material")
      end,
    }
}


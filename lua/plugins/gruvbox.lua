return {
  {
    "ellisonleao/gruvbox.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      vim.o.background = "dark"
      require("gruvbox").setup({
        contrast = "hard",
        transparent_mode = true, -- this is the correct option
      })
      vim.cmd("colorscheme gruvbox")
    end,
  },
}

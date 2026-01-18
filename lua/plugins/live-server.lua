return {
  "barrett-ruth/live-server.nvim",
  cmd = { "LiveServerStart", "LiveServerStop" },
  build = "npm install -g live-server",

  keys = {
    { "<leader>cz", "<cmd>LiveServerStart<cr>", desc = "Start Live Server" },
    { "<leader>cx", "<cmd>LiveServerStop<cr>", desc = "Stop Live Server" },
  },

  config = function()
    require("live-server").setup({
      port = 8080,
      browser_command = "cmd.exe /c start", -- Windows 11
    })
  end,
}

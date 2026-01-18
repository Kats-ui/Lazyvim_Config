return {
  {
    "akinsho/toggleterm.nvim",
    version = "*",
    config = function()
      require("toggleterm").setup({
        -- VSCode-like bottom panel
        direction = "horizontal",
        size = 15, -- height of the terminal window
        shade_terminals = true,
        start_in_insert = true,
      })

      -- Toggle terminal panel manually
      vim.keymap.set("n", "<leader>ct", "<cmd>ToggleTerm<CR>", { desc = "Toggle terminal panel" })

      -- Run current file like VSCode's "Run"
      local function run_file()
        local ft = vim.bo.filetype
        local file = vim.fn.expand("%")
        local cmd = ""
        if ft == "python" then
          cmd = "python " .. file
        elseif ft == "cpp" then
          local output = vim.fn.expand("%:r")
          if vim.loop.os_uname().sysname == "Windows_NT" then
            cmd = "g++ " .. file .. " -o " .. output .. " && " .. output .. ".exe"
          else
            cmd = "g++ " .. file .. " -o " .. output .. " && ./" .. output
          end
        elseif ft == "c" then
          local output = vim.fn.expand("%:r")
          if vim.loop.os_uname().sysname == "Windows_NT" then
            cmd = "gcc " .. file .. " -o " .. output .. " && " .. output .. ".exe"
          else
            cmd = "gcc " .. file .. " -o " .. output .. " && ./" .. output
          end
        elseif ft == "java" then
          local classname = vim.fn.expand("%:t:r")
          cmd = "javac " .. file .. " && java " .. classname
        else
          vim.notify("No run command configured for filetype: " .. ft, vim.log.levels.WARN)
          return
        end
        require("toggleterm.terminal").Terminal
          :new({ cmd = cmd, direction = "horizontal", close_on_exit = false })
          :toggle()
      end

      -- Keymap: <leader>cR (like VSCode's Run)
      vim.keymap.set("n", "<leader>cv", run_file, { desc = "Run current file" })
    end,
  },
}

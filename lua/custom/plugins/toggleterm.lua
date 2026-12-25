return {
  {
    "akinsho/toggleterm.nvim",
    version = "*",
    opts = {
      direction = "float",
    },
    config = function(_, opts)
      require("toggleterm").setup(opts)
      local Terminal = require("toggleterm.terminal").Terminal
      local term = Terminal:new({
        direction = "float",
        hidden = true,
      })

      -- Toggle terminal
      vim.keymap.set("n", "<leader>tt", function()
        term:toggle()
      end, { desc = "Toggle Terminal" })

      -- Open terminal in current file's directory
      vim.api.nvim_create_user_command("CDHere", function()
        local dir = vim.fn.expand("%:p:h")
        term:open()
        term:send('cd "' .. dir .. '"', true)
      end, { desc = "CD to current file directory" })

      vim.keymap.set("n", "<leader>th", "<cmd>CDHere<CR>", {
        desc = "CD to current directory",
      })

      -- Build & Run current CMake project (auto-detects target name, auto-configures)
      vim.keymap.set("n", "<leader>gg", function()
        local start_dir = vim.fn.expand("%:p:h")

        local found = vim.fs.find("CMakeLists.txt", {
          path = start_dir,
          upward = true,
          limit = 1,
        })

        if #found == 0 then
          vim.notify("No CMakeLists.txt found above " .. start_dir, vim.log.levels.ERROR)
          return
        end

        local cmake_file = found[1]
        local found_root = vim.fs.dirname(cmake_file)

        local f = io.open(cmake_file, "r")
        local target = nil
        for line in f:lines() do
          target = line:match("add_executable%(%s*([%w_%-]+)")
          if target then break end
        end
        f:close()

        if not target then
          vim.notify("No add_executable target found in " .. cmake_file, vim.log.levels.ERROR)
          return
        end

        local build_dir = found_root .. "/build"
        local cmd

        if vim.fn.isdirectory(build_dir) == 0 or vim.fn.filereadable(build_dir .. "/Makefile") == 0 then
          cmd = string.format(
            'cd "%s" && cmake -S . -B build && cmake --build build && ./build/%s',
            found_root, target
          )
        else
          cmd = string.format(
            'cd "%s" && cmake --build build && ./build/%s',
            found_root, target
          )
        end

        term:open()
        term:send(cmd, true)
      end, { desc = "Build & Run Current Project" })
    end,
  },
}

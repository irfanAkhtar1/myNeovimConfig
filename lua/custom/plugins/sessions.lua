return {
  -- This pure configuration block sets up session variables
  -- without declaring unnecessary key definitions or dependencies
  dir = vim.fn.stdpath("config"),
  name = "local_sessions",
  config = function()
    -- Ensure session tracking records global elements like bufferline ordering
    vim.opt.sessionoptions = { "buffers", "curdir", "tabpages", "winsize", "help", "globals", "folds" }
  end
}

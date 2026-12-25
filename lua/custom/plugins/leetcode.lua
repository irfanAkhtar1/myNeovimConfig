return {
  {
    "kawre/leetcode.nvim",
    build = ":TSUpdate html", -- Required to parse problem descriptions
    dependencies = {
      "nvim-telescope/telescope.nvim",
      "nvim-lua/plenary.nvim",
      "MunifTanjim/nui.nvim",
      "nvim-treesitter/nvim-treesitter",
      "nvim-tree/nvim-web-devicons",
    },
    opts = {
      -- Set your preferred programming language here
      lang = "python", 
    },
  },
}

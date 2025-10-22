return {
  "folke/which-key.nvim",
  enabled = true,
  optional = true,
  opts = {
    spec = {
      { "<leader>t", group = "Terminal" },
      { "<leader>tg", desc = "General Terminal" },
      { "<leader>ts", desc = "Server Terminal" },
      { "<leader>tt", desc = "Test Terminal" },
      { "<leader>tG", desc = "Git Terminal" },
      { "<leader>td", desc = "Database Terminal" },
      { "<leader>T", desc = "Toggle Last Terminal" },
    },
  },
}

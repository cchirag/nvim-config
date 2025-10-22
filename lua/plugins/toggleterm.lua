return {
  {
    "akinsho/toggleterm.nvim",
    version = "*",
    config = function()
      require("toggleterm").setup({
        size = 20,
        open_mapping = [[<c-\>]], -- Ctrl+\ to toggle
        hide_numbers = true,
        shade_terminals = true,
        shading_factor = 2,
        start_in_insert = true,
        insert_mappings = true,
        terminal_mappings = true,
        persist_size = true,
        persist_mode = true,
        direction = "float", -- All terminals will be floating
        close_on_exit = false,
        shell = vim.o.shell,
        auto_scroll = true,
        float_opts = {
          border = "curved",
          width = math.floor(vim.o.columns * 0.8),
          height = math.floor(vim.o.lines * 0.8),
          winblend = 0,
        },
        winbar = {
          enabled = false,
        },
      })

      -- Multiple persistent terminals with specific purposes
      local Terminal = require("toggleterm.terminal").Terminal

      -- Terminal 1: General purpose
      local general_term = Terminal:new({
        cmd = vim.o.shell,
        direction = "float",
        float_opts = {
          border = "curved",
          width = math.floor(vim.o.columns * 0.8),
          height = math.floor(vim.o.lines * 0.8),
        },
        count = 1,
      })

      -- Terminal 2: Server/Dev
      local server_term = Terminal:new({
        cmd = vim.o.shell,
        direction = "float",
        float_opts = {
          border = "curved",
          width = math.floor(vim.o.columns * 0.8),
          height = math.floor(vim.o.lines * 0.8),
        },
        count = 2,
      })

      -- Terminal 3: Tests
      local test_term = Terminal:new({
        cmd = vim.o.shell,
        direction = "float",
        float_opts = {
          border = "curved",
          width = math.floor(vim.o.columns * 0.8),
          height = math.floor(vim.o.lines * 0.8),
        },
        count = 3,
      })

      -- Terminal 4: Git operations
      local git_term = Terminal:new({
        cmd = vim.o.shell,
        direction = "float",
        float_opts = {
          border = "curved",
          width = math.floor(vim.o.columns * 0.8),
          height = math.floor(vim.o.lines * 0.8),
        },
        count = 4,
      })

      -- Terminal 5: Database
      local db_term = Terminal:new({
        cmd = vim.o.shell,
        direction = "float",
        float_opts = {
          border = "curved",
          width = math.floor(vim.o.columns * 0.8),
          height = math.floor(vim.o.lines * 0.8),
        },
        count = 5,
      })

      -- Custom toggle functions
      function _G.general_toggle()
        general_term:toggle()
      end

      function _G.server_toggle()
        server_term:toggle()
      end

      function _G.test_toggle()
        test_term:toggle()
      end

      function _G.git_toggle()
        git_term:toggle()
      end

      function _G.db_toggle()
        db_term:toggle()
      end

      -- Key mappings with which-key integration
      local opts = { noremap = true, silent = true }

      -- Individual terminal toggles
      vim.keymap.set("n", "<leader>tg", "<cmd>lua general_toggle()<CR>", { desc = "General Terminal" })
      vim.keymap.set("n", "<leader>ts", "<cmd>lua server_toggle()<CR>", { desc = "Server Terminal" })
      vim.keymap.set("n", "<leader>tt", "<cmd>lua test_toggle()<CR>", { desc = "Test Terminal" })
      vim.keymap.set("n", "<leader>tG", "<cmd>lua git_toggle()<CR>", { desc = "Git Terminal" })
      vim.keymap.set("n", "<leader>td", "<cmd>lua db_toggle()<CR>", { desc = "Database Terminal" })

      -- General toggle (last used)
      vim.keymap.set("n", "<leader>T", "<cmd>ToggleTerm direction=float<cr>", { desc = "Toggle Last Terminal" })

      -- Terminal mode mappings
      vim.keymap.set("t", "<esc>", [[<C-\><C-n>]], opts) -- Escape to normal mode
      vim.keymap.set("t", "<C-h>", [[<Cmd>wincmd h<CR>]], opts)
      vim.keymap.set("t", "<C-j>", [[<Cmd>wincmd j<CR>]], opts)
      vim.keymap.set("t", "<C-k>", [[<Cmd>wincmd k<CR>]], opts)
      vim.keymap.set("t", "<C-l>", [[<Cmd>wincmd l<CR>]], opts)
    end,
    keys = {
      {
        "<leader>tg",
        function()
          _G.general_toggle()
        end,
        desc = "General Terminal",
      },
      {
        "<leader>ts",
        function()
          _G.server_toggle()
        end,
        desc = "Server Terminal",
      },
      {
        "<leader>tt",
        function()
          _G.test_toggle()
        end,
        desc = "Test Terminal",
      },
      {
        "<leader>tG",
        function()
          _G.git_toggle()
        end,
        desc = "Git Terminal",
      },
      {
        "<leader>td",
        function()
          _G.db_toggle()
        end,
        desc = "Database Terminal",
      },
      { "<leader>T", "<cmd>ToggleTerm direction=float<cr>", desc = "Toggle Last Terminal" },
      { "<c-\\>", "<cmd>ToggleTerm direction=float<cr>", desc = "Toggle Terminal" },
    },
  },
}

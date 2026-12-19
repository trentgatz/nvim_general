return {
  {
    "nvim-telescope/telescope.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
    },
    keys = {
      { "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "Find Files" },
      { "<leader>fg", "<cmd>Telescope live_grep<cr>", desc = "Live Grep" },
      { "<leader>fb", "<cmd>Telescope buffers<cr>", desc = "Buffers" },
      { "<leader>fh", "<cmd>Telescope help_tags<cr>", desc = "Help Tags" },
    },
    config = function()
      local action_state = require("telescope.actions.state")
      local builtin = require("telescope.builtin")

      local function toggle_to_grep()
        builtin.live_grep({ default_text = action_state.get_current_line() })
      end

      local function toggle_to_files()
        builtin.find_files({ default_text = action_state.get_current_line() })
      end

      require("telescope").setup({
        pickers = {
          find_files = {
            mappings = {
              i = { ["<C-f>"] = toggle_to_grep },
              n = { ["<C-f>"] = toggle_to_grep },
            },
          },
          live_grep = {
            mappings = {
              i = { ["<C-f>"] = toggle_to_files },
              n = { ["<C-f>"] = toggle_to_files },
            },
          },
        },
      })
    end,
  },
}

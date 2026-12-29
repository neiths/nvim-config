return {
  {
    "akinsho/git-conflict.nvim",
    event = "BufReadPre",
    cmd = {
      "GitConflictChooseOurs",
      "GitConflictChooseTheirs",
      "GitConflictChooseBoth",
      "GitConflictChooseNone",
      "GitConflictNextConflict",
      "GitConflictPrevConflict",
      "GitConflictListQf",
      "GitConflictRefresh",
    },
    keys = {
      { "<leader>gcq", "<cmd>GitConflictListQf<cr>", desc = "Git Conflict: List All (Quickfix)" },
      { "<leader>gcr", "<cmd>GitConflictRefresh<cr>", desc = "Git Conflict: Refresh" },
    },
    opts = {
      default_mappings = {
        ours = "<leader>gco",
        theirs = "<leader>gct",
        none = "<leader>gc0",
        both = "<leader>gcb",
        next = "]x",
        prev = "[x",
      },
      default_commands = true,
      -- Keep false on Neovim 0.13+: vim.diagnostic.disable was removed
      disable_diagnostics = false,
      list_opener = "copen",
      highlights = {
        incoming = "DiffAdd",
        current = "DiffText",
      },
    },
    config = function(_, opts)
      local gc = require("git-conflict")
      gc.setup(opts)
      -- Workaround upstream bug on main (PR #97) where these commands pass '<Plug>' strings
      local cmds = {
        GitConflictChooseOurs = function()
          gc.choose("ours")
        end,
        GitConflictChooseTheirs = function()
          gc.choose("theirs")
        end,
        GitConflictChooseBoth = function()
          gc.choose("both")
        end,
        GitConflictChooseBase = function()
          gc.choose("base")
        end,
        GitConflictChooseNone = function()
          gc.choose("none")
        end,
        GitConflictNextConflict = function()
          gc.find_next("ours")
        end,
        GitConflictPrevConflict = function()
          gc.find_prev("ours")
        end,
      }
      for name, fn in pairs(cmds) do
        vim.api.nvim_create_user_command(name, fn, { nargs = 0, force = true })
      end
    end,
  },
  {
    "folke/which-key.nvim",
    optional = true,
    opts = {
      spec = {
        { "<leader>gc", group = "conflicts" },
      },
    },
  },
}

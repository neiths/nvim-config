return {
  -- 1. Automatically convert .ipynb to markdown/python format on the fly
  {
    "GCBallesteros/jupytext.nvim",
    opts = {
      style = "markdown",
      output_extension = "md",
      force_ft = "markdown",
    },
  },

  -- 2. Quarto manages multi-language code cells and orchestrates running them
  {
    "quarto-dev/quarto-nvim",
    dependencies = {
      "jmbuhr/otter.nvim",
      "nvim-treesitter/nvim-treesitter",
    },
    opts = {
      lspFeatures = {
        languages = { "python" },
        chunks = "all",
        diagnostics = { enabled = true },
        completion = { enabled = true },
      },
    },
  },

  -- 3. Molten.nvim acts as the interactive Jupyter Kernel runner
  {
    "benlubas/molten-nvim",
    version = "^1.0.0", -- stable versioning
    build = ":UpdateRemotePlugins",
    init = function()
      -- Configure molten behavior
      vim.g.molten_auto_open_output = false
      vim.g.molten_wrap_output = true
      vim.g.molten_virt_text_output = true
      vim.g.molten_virt_lines_off_by_1 = true
    end,
  },
}

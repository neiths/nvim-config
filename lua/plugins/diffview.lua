return {
  "sindrets/diffview.nvim",
  cmd = {
    "DiffviewOpen",
    "DiffviewClose",
    "DiffviewToggleFiles",
    "DiffviewFocusFiles",
    "DiffviewRefresh",
    "DiffviewFileHistory",
  },
  keys = {
    { "<leader>gv", "<cmd>DiffviewOpen<cr>", desc = "Diffview: Open (Merge/Diff)" },
    { "<leader>gV", "<cmd>DiffviewClose<cr>", desc = "Diffview: Close" },
    { "<leader>gH", "<cmd>DiffviewFileHistory %<cr>", desc = "Diffview: Current File History" },
  },
  opts = {
    view = {
      merge_tool = {
        -- 3-way side-by-side: OURS | LOCAL (Result) | THEIRS
        layout = "diff3_horizontal",
        disable_diagnostics = true,
        winbar_info = true,
      },
    },
  },
}

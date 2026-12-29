-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
-- Initialize Molten and select your Jupyter environment kernel
vim.keymap.set("n", "<leader>mi", ":MoltenInit<CR>", { desc = "Initialize Molten" })

-- Cell Execution Shortcuts
vim.keymap.set("n", "<leader>mx", ":MoltenExecuteOperator<CR>", { desc = "Execute Operator" })
vim.keymap.set("n", "<leader>me", ":MoltenEvaluateLine<CR>", { desc = "Evaluate Line" })
vim.keymap.set("x", "<leader>me", ":<C-u>MoltenEvaluateVisual<CR>", { desc = "Evaluate Visual" })

-- Output Controls
vim.keymap.set("n", "<leader>mo", ":MoltenShowOutput<CR>", { desc = "Show Output Cell" })
vim.keymap.set("n", "<leader>mh", ":MoltenHideOutput<CR>", { desc = "Hide Output Cell" })
vim.keymap.set("n", "<leader>md", ":MoltenDelete<CR>", { desc = "Delete Cell Output" })

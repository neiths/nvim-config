-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- Visual focus effects to clearly highlight the active split window
do
  local group = vim.api.nvim_create_augroup("user_window_focus", { clear = true })
  local flash_ns = vim.api.nvim_create_namespace("user_win_focus_flash")
  local excluded_ft = {
    snacks_dashboard = true,
    alpha = true,
    dashboard = true,
    snacks_picker_input = true,
  }
  local last_win = nil

  local function is_normal_win(win)
    return win
      and vim.api.nvim_win_is_valid(win)
      and vim.api.nvim_win_get_config(win).relative == ""
  end

  local function is_excluded_buf(buf)
    return not vim.api.nvim_buf_is_valid(buf)
      or excluded_ft[vim.bo[buf].filetype]
      or vim.bo[buf].buftype == "prompt"
  end

  local function is_file_buf(buf)
    return vim.api.nvim_buf_is_valid(buf)
      and vim.bo[buf].buftype == ""
      and not excluded_ft[vim.bo[buf].filetype]
  end

  local function apply_win_focus(win, active)
    if not is_normal_win(win) then
      return
    end
    local buf = vim.api.nvim_win_get_buf(win)
    if not is_excluded_buf(buf) then
      vim.wo[win].cursorline = active
    end
    if is_file_buf(buf) then
      vim.wo[win].winbar = active and " ● %f %m" or "   %f %m"
    else
      vim.wo[win].winbar = ""
    end
  end

  local function flash_cursor_line(win)
    if not is_normal_win(win) then
      return
    end
    local buf = vim.api.nvim_win_get_buf(win)
    if not vim.api.nvim_buf_is_valid(buf) or vim.bo[buf].buftype == "terminal" or is_excluded_buf(buf) then
      return
    end
    local row = vim.api.nvim_win_get_cursor(win)[1] - 1
    if row < 0 or row >= vim.api.nvim_buf_line_count(buf) then
      return
    end
    local mark_id = vim.api.nvim_buf_set_extmark(buf, flash_ns, row, 0, {
      line_hl_group = "Search",
      priority = 200,
    })
    vim.defer_fn(function()
      if vim.api.nvim_buf_is_valid(buf) then
        vim.api.nvim_buf_del_extmark(buf, flash_ns, mark_id)
      end
    end, 180)
  end

  vim.api.nvim_create_autocmd({ "WinEnter", "BufEnter" }, {
    group = group,
    callback = function(ev)
      local win = vim.api.nvim_get_current_win()
      if not is_normal_win(win) then
        return
      end
      apply_win_focus(win, true)
      if ev.event == "WinEnter" and win ~= last_win then
        if last_win ~= nil then
          flash_cursor_line(win)
        end
        last_win = win
      end
    end,
  })

  vim.api.nvim_create_autocmd("WinLeave", {
    group = group,
    callback = function()
      local win = vim.api.nvim_get_current_win()
      if is_normal_win(win) then
        apply_win_focus(win, false)
      end
    end,
  })

  -- Apply immediately on startup since LazyVim loads autocmds on VeryLazy
  local cur_win = vim.api.nvim_get_current_win()
  for _, win in ipairs(vim.api.nvim_list_wins()) do
    if is_normal_win(win) then
      apply_win_focus(win, win == cur_win)
    end
  end
  if is_normal_win(cur_win) then
    last_win = cur_win
  end
end

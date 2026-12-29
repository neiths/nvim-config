return {
  "okuuva/auto-save.nvim",
  cmd = "ASToggle",
  event = { "InsertLeave", "TextChanged" },
  opts = {
    debounce_delay = 1000, -- wait 1 second after typing stops
    execution_message = {
      message = function()
        return ""
      end, -- clean silent saves
    },
  },
}

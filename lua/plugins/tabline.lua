return {
  "akinsho/bufferline.nvim",
  version = "*",
  dependencies = "nvim-tree/nvim-web-devicons",
  event = "VeryLazy",
  opts = {
    options = {
      mode = "buffers",
      diagnostics = "nvim_lsp",
      diagnostics_indicator = function(_, _, diag)
        local s = ""
        if diag.error and diag.error > 0 then
          s = s .. "E" .. diag.error .. " "
        end
        if diag.warning and diag.warning > 0 then
          s = s .. "W" .. diag.warning
        end
        return vim.trim(s)
      end,
      offsets = {
        filetype = "neo-tree",
        text = "Filer",
        text_align = "left",
        separator = true,
      },
      show_buffer_icons = true,
      show_close_icon = false,
      show_buffer_close_icons = true,
      separator_style = "slant",
    },
  },
}

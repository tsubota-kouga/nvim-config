vim.keymap.set("n", "<leader>ld", function()
  local line = vim.fn.line(".") - 1
  local diags = vim.diagnostic.get(0, { lnum = line })

  if #diags > 0 then
    vim.diagnostic.open_float(nil, {
      focus = false,
      border = "rounded",
    })
  else
    vim.diagnostic.setqflist({ open = true })
  end
end, { desc = "Diagnostics (line or list)" })

vim.keymap.set("n", "<leader>lgd", vim.lsp.buf.definition, { desc = "LSP: Definition" })
vim.keymap.set("n", "<leader>lgi", vim.lsp.buf.implementation, { desc = "LSP: Implementation" })
vim.keymap.set("n", "<leader>lgr", vim.lsp.buf.references, { desc = "LSP: References" })
vim.keymap.set("n", "<leader>lgt", vim.lsp.buf.type_definition, { desc = "LSP: Type definition" })
vim.keymap.set("n", "<leader>lr", vim.lsp.buf.rename, { desc = "LSP: Rename variable" })

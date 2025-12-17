-- diagnostics.lua
-- Focused diagnostics: show detailed diagnostics only for the current line

vim.diagnostic.config({
  virtual_text = false,
  virtual_lines = { 
  	current_line = true
	-- LSPから得られる診断データの詳細レベル調整(ERRORにするexample)
	-- severity = vim.diagnostic.severity.ERROR
  },
  signs = true,
  underline = true,
  severity_sort = true,
  update_in_insert = false,
})

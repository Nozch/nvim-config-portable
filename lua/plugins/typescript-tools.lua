-- lua/plugins/typescript-tools.lua
return {
  "pmizio/typescript-tools.nvim",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "neovim/nvim-lspconfig",
  },
  ft = {
    "typescript",
    "typescriptreact",
    "javascript",
    "javascriptreact",
  },
  config = function()
    require("typescript-tools").setup({
	cmd = { "pnpm", "exec", "typescript-language-server", "--stdio" },
      on_attach = function(client, bufnr)
        -- LSP 用のキーマップ等
      end,
      settings = {
        separate_diagnostic_server = true,
        publish_diagnostic_on = "insert_leave",
        tsserver_max_memory = "auto",
        tsserver_locale = "en",
        complete_function_calls = false,
        code_lens = "off",
        jsx_close_tag = {
          enable = false,
          filetypes = { "javascriptreact", "typescriptreact" },
        },
      },
    })
  end,
}


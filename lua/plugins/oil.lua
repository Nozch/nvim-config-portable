-- lua/plugins/oil.lua
return {
  "stevearc/oil.nvim",
  cmd = "Oil",
  lazy = false,
  keys = {
    -- いま開いているファイルのディレクトリをOilで開く
    { "-", "<cmd>Oil<cr>", desc = "Oil: open parent directory" },

    -- いまのバッファの親ディレクトリ（編集してるファイル基準）を開きたい場合
    -- { "-", function() require("oil").open() end, desc = "Oil: open parent directory" },

    -- カレントディレクトリをOilで開く
    { "<leader>fo", "<cmd>Oil .<cr>", desc = "Oil: open cwd" },
  },
  opts = {
    -- 右側のプレビューを使うか（true だと Enter でプレビュー寄りの挙動になりやすい）
    preview = false,

    -- 隠しファイル表示（.gitignore とは別）
    view_options = {
      show_hidden = true,
    },

    -- 便利度が上がる既定キー
    use_default_keymaps = true,

    -- バッファローカルな操作感に寄せる（好み）
    keymaps = {
      ["q"] = "actions.close",
      ["<Esc>"] = "actions.close",

      -- ここは好み：Enterで「開く」、Ctrl+vでvsplit等はデフォでも入っています
      -- ["<CR>"] = "actions.select",
    },
  },
  config = function(_, opts)
    require("oil").setup(opts)

    -- もし netrw を完全に使わないなら（推奨：Oilに寄せるなら）
    vim.g.loaded_netrw = 1
    vim.g.loaded_netrwPlugin = 1
  end,
}


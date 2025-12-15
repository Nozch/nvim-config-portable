# Neovim 設定メモ

このリポジトリは、`~/.config/nvim` を丸ごと Git 管理している。

## 前提環境

- OS: Ubuntu 24.xx
- Neovim: v0.11（AppImage でインストール）
- shell: bash
- Node.js / pnpm:
  - TypeScript / JavaScript の LSP 用に必要
  - このリポジトリでは管理しない

## いま出来ること

- ファイル操作
  - Oil を使用
  - `-` キーで親ディレクトリを開く

- 検索
  - Telescope を使用
  - ファイル検索
  - ripgrep による全文検索
  - バッファ一覧

- LSP
  - 対象: js / jsx / ts / tsx
  - `pmizio/typescript-tools.nvim` を使用

## メモ

- LSP設定はまだ探索中(とりあえず動く状態ではあるのでバックアップ目的)


## 今はやらないこと

- macOS や他ディストリビューション対応
- 設定の完全な分割・整理
- 汎用 dotfiles としての公開


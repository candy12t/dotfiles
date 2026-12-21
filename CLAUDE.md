# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## 概要

nix-darwin と home-manager を使った macOS 向けの Nix Flake ベースのdotfilesリポジトリ。

## よく使うコマンド

### 設定の適用

```bash
# 設定をシステムに適用する（通常の運用）
darwin-rebuild switch --flake .#MacBookAir

# 適用せずにビルドのみ行う（検証用）
darwin-rebuild build --flake .#MacBookAir

# 全ホストをビルドして検証する（CI と同じ）
nix flake check

# nix-darwin 未インストール時の初回セットアップ
nix run nix-darwin -- switch --flake .#MacBookAir
```

### Flake の更新

```bash
# すべての flake inputs を更新（flake.lock を更新）
nix flake update

# 特定の input のみ更新（例: llm-agents）
nix flake update llm-agents
```

## アーキテクチャ

### ディレクトリ構成

- **`flake.nix`** — エントリーポイント。`mkDarwinSystem` ヘルパー関数で `nix/hosts/` 以下の各ホスト設定から `darwinConfigurations` を生成する。modules は `./nix/darwin` と `./nix/hosts/<hostName>` の2つだけで、配線は各モジュール側で行う。主要 flake inputs:
  - `llm-agents` — `claude-code` を提供（`nix/home/packages.nix` でインストール）
  - `nix-index-database` — `comma`（`, <cmd>` で任意の nix パッケージを一時実行できる）を提供
- **`nix/hosts/default.nix`** — 各ホストのメタデータ（username、system、homeDir）。attr 名が構成名になる（`.#MacBookAir` = 個人、`.#work` = 会社 Mac）。attr 名は `hostName` として各モジュールに渡り、MacBookAir ではコンピュータ名・ホスト名に使う。新しいマシンを追加する場合はここに追記し、`nix/hosts/<hostName>/` を作成する。
- **`nix/hosts/<hostName>/`** — ホスト固有の設定。`darwin.nix`（nix-darwin モジュール）と `home.nix`（home-manager モジュール）を置き、`default.nix` が両者を配線する（`home.nix` は `home-manager.users.<username>.imports` に追加）。リスト型オプション（casks、packages など）は共通設定にマージされる。work で信頼させる CA 証明書（Cato Networks）も `nix/hosts/work/` に置く。
- **`examples/`** — git 管理しないローカル設定（`~/.zshrc.local`、`~/.config/git/local.gitconfig`）のテンプレート。**会社名・org 名・社内用の値などはリポジトリ（public）に書かず、これらのローカルファイルに置く。**
- **`nix/darwin/`** — nix-darwin モジュール。関心ごとにファイルを分け、`default.nix` が imports する（`users.nix`、`system-defaults.nix`、`nix.nix`、`nh.nix`、`security.nix`、`homebrew.nix`、`home-manager.nix`）。
- **`nix/home/`** — home-manager モジュール。`packages.nix` がユーザーパッケージ一覧、`theme.nix` が配色（tokyonight）の有効化と style の指定、`<tool>.nix` が各ツールの設定。
- **`nix/modules/home/`** — オプションを定義する自作の home-manager モジュール。`nix/home/` は自分用の設定値だけを書き、オプション定義はこちらに置く。
  - `tokyonight/` — `tokyonight.{enable,style}` と、ターゲットごとの `tokyonight.<target>.{enable,style}`（bat、delta、eza、fzf、iterm2、neovim、tmux）を提供する。ターゲットは `programs.<x>.enable` が有効なときだけ適用される（iterm2 は home-manager にモジュールがないため、`nix/home/iterm2.nix` が `tokyonight.iterm2.colorsFile` を参照する）。読み取り専用の `tokyonight.palette` / `tokyonight.<target>.palette` で style に応じた色（`blue`、`bg_dark` など）を参照できる。neovim ターゲットは `vim.g.tokyonight_style` を設定し、`config/nvim/lua/plugins/colorscheme.lua` がそれを読む。`package.nix` は `config/nvim/nvim-pack-lock.json` の tokyonight.nvim のコミットを取得するため、Neovim で `:packupdate` した後にリビルドすれば Nix 側の配色も追従する。
- **`nix/pkgs/`** — `nix/home/packages.nix` でインストールする、nixpkgs にないパッケージ。overlay は使わず、利用側で `pkgs.callPackage` する。
- **`config/`** — 実際の設定ファイル。`config/nvim/` と `config/efm-langserver/` は home-manager から `mkOutOfStoreSymlink` でシンボリックリンクされるため、**変更がリビルドなしで即反映される**。`config/herdr/` も `nix/home/herdr.nix` で同様にリンクするが、`nix/home/default.nix` の imports でコメントアウトしているため現在は無効。`config/claude/` は手動管理（シンボリックリンク不使用）。

### 設定の分担

| 変更したいもの | 編集するファイル |
|---|---|
| macOS システム設定（Dock、Finder、キーボードなど） | `nix/darwin/system-defaults.nix` |
| Nix の設定（substituters など） | `nix/darwin/nix.nix` |
| Homebrew casks（共通） | `nix/darwin/homebrew.nix` |
| ホスト固有の casks・システム設定 | `nix/hosts/<hostName>/darwin.nix` |
| ホスト固有のパッケージ・git・zsh 設定 | `nix/hosts/<hostName>/home.nix` |
| 公開したくないマシン固有の設定 | `~/.zshrc.local`、`~/.config/git/local.gitconfig`（`examples/` 参照） |
| ユーザー情報（username, homeDir） | `nix/hosts/default.nix` |
| ユーザーパッケージ（CLI ツールなど） | `nix/home/packages.nix` |
| シェル・ツール設定（zsh、tmux など） | `nix/home/<tool>.nix` |
| 配色（tokyonight の style、ターゲットごとの有効化） | `nix/home/theme.nix` |
| 配色を適用するツールの追加 | `nix/modules/home/tokyonight/<target>.nix` を作成し `default.nix` の `imports` に追記 |
| Neovim / efm-langserver の設定 | `config/nvim/`、`config/efm-langserver/` |
| Tree-sitter のパーサー（言語）の追加 | `nix/home/nvim.nix` の `nvim-treesitter.withPlugins` |
| 新しいツールモジュール追加 | `nix/home/<tool>.nix` を作成し `nix/home/default.nix` の `imports` に追記 |

### Neovim 設定の扱い

`nix/home/nvim.nix` は Neovim 本体、LSP/formatter、nvim-treesitter をインストールするだけで、実際の設定は `config/nvim/` をシンボリックリンクしている。そのため `config/nvim/` 内の変更は `darwin-rebuild switch` 不要で即時反映される。

プラグインは基本的に vim.pack（`config/nvim/nvim-pack-lock.json`）で管理するが、nvim-treesitter だけはパーサーとクエリのバージョンを揃えるため nixpkgs の `vimPlugins.nvim-treesitter.withPlugins` で管理する。バージョンは nixpkgs（`flake.lock`）で決まり、`:packupdate` ではなく `nix flake update nixpkgs` とリビルドで更新する。パーサーの追加・削除もリビルドが必要。

### Lua フォーマッター

`config/nvim/stylua.toml` がある。Neovim の Lua 設定を編集する際は stylua の設定に従うこと。

### Nix メンテナンス

`nix/darwin/nh.nix` の launchd デーモンが毎週 `nh clean all` を実行し、システム・ユーザーの最新世代以外を自動で削除する。手動で行う場合:

```bash
# 古い世代を削除してストアを整理
nix-collect-garbage -d

# システム全体のプロファイルも含めて GC
sudo nix-collect-garbage -d
```

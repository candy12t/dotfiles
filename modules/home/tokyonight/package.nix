# folke/tokyonight.nvim（extras/ の各ツール向け配色を利用）
#
# rev は Neovim のプラグインと揃えるため nvim-pack-lock.json から取得する。
# Neovim で :packupdate した後にリビルドすれば追従する。
{
  lib,
  packLock,
}:

# type = "github" の tarball はハッシュなしでは内容を検証できないため、
# git で取得してコミットハッシュ（rev）で内容を検証する。
builtins.fetchTree {
  type = "git";
  url = "https://github.com/folke/tokyonight.nvim";
  rev = (lib.importJSON packLock).plugins."tokyonight.nvim".rev;
  shallow = true;
}

{ config, lib, ... }:
let
  tokyonight = import ./lib.nix { inherit config lib; };
  cfg = config.tokyonight.neovim;
in
{
  options.tokyonight.neovim = tokyonight.mkTargetOptions "neovim";

  # 設定本体は Nix 管理外のため、style だけを vim.g 経由で colorscheme.lua に渡す
  config = lib.mkIf (cfg.enable && config.programs.neovim.enable) {
    programs.neovim.initLua = ''
      vim.g.tokyonight_style = "${cfg.style}"
    '';
  };
}

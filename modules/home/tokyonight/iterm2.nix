{ config, lib, ... }:
let
  tokyonight = import ./lib.nix { inherit config lib; };
  cfg = config.tokyonight.iterm2;
in
{
  # home-manager に iTerm2 のモジュールがないため、設定側が colorsFile を参照する
  options.tokyonight.iterm2 = tokyonight.mkTargetOptions "iterm2" // {
    colorsFile = lib.mkOption {
      type = lib.types.path;
      readOnly = true;
      default = "${config.tokyonight.package}/extras/iterm/tokyonight_${cfg.style}.itermcolors";
      defaultText = lib.literalMD "itermcolors of the selected style";
    };
  };
}

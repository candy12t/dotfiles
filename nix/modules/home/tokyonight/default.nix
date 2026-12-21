{
  config,
  lib,
  pkgs,
  ...
}:
let
  tokyonight = import ./lib.nix { inherit config lib; };
in
{
  imports = [
    ./bat.nix
    ./delta.nix
    ./eza.nix
    ./fzf.nix
    ./iterm2.nix
    ./neovim.nix
    ./tmux.nix
  ];

  options.tokyonight = {
    enable = lib.mkEnableOption "tokyonight for all supported targets";
    style = lib.mkOption {
      type = tokyonight.styleType;
      default = "moon";
    };
    package = lib.mkOption {
      type = lib.types.package;
      default = pkgs.callPackage ./package.nix {
        packLock = ../../../../config/nvim/nvim-pack-lock.json;
      };
      defaultText = lib.literalMD "folke/tokyonight.nvim pinned by config/nvim/nvim-pack-lock.json";
    };
    palette = tokyonight.paletteOption config.tokyonight.style;
  };
}

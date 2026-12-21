{ config, lib, ... }:
let
  tokyonight = import ./lib.nix { inherit config lib; };
  cfg = config.tokyonight.delta;
in
{
  options.tokyonight.delta = tokyonight.mkTargetOptions "delta";

  config = lib.mkIf (cfg.enable && config.programs.delta.enable) {
    # local.gitconfig など後続の include で上書きできるよう先頭に置く
    programs.git.includes = lib.mkBefore [
      { path = "${config.tokyonight.package}/extras/delta/tokyonight_${cfg.style}.gitconfig"; }
    ];
  };
}

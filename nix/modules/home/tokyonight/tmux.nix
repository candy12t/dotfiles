{ config, lib, ... }:
let
  tokyonight = import ./lib.nix { inherit config lib; };
  cfg = config.tokyonight.tmux;
in
{
  options.tokyonight.tmux = tokyonight.mkTargetOptions "tmux";

  # extraConfig 内のプラグイン読み込み（status-right を参照する prefix-highlight など）より先に配色を設定する
  config = lib.mkIf (cfg.enable && config.programs.tmux.enable) {
    programs.tmux.extraConfig = lib.mkBefore ''
      source-file ${config.tokyonight.package}/extras/tmux/tokyonight_${cfg.style}.tmux
    '';
  };
}

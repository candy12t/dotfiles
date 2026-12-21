{
  config,
  lib,
  pkgs,
  ...
}:
let
  tokyonight = import ./lib.nix { inherit config lib; };
  cfg = config.tokyonight.fzf;
  fzfOpts = pkgs.runCommand "tokyonight-${cfg.style}-fzf-opts" { } ''
    FZF_DEFAULT_OPTS=
    . ${config.tokyonight.package}/extras/fzf/tokyonight_${cfg.style}.sh
    printf '%s\n' "$FZF_DEFAULT_OPTS" > $out
  '';
in
{
  options.tokyonight.fzf = tokyonight.mkTargetOptions "fzf";

  config = lib.mkIf (cfg.enable && config.programs.fzf.enable) {
    xdg.configFile."fzf/tokyonight".source = fzfOpts;

    home.sessionVariables.FZF_DEFAULT_OPTS_FILE = "${config.xdg.configHome}/fzf/tokyonight";
  };
}

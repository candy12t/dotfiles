{
  config,
  lib,
  pkgs,
  ...
}:
let
  tokyonight = import ./lib.nix { inherit config lib; };
  cfg = config.tokyonight.eza;
  fromYaml =
    path:
    builtins.fromJSON (
      builtins.readFile (
        pkgs.runCommand "yaml-to-json" { }
          "${pkgs.remarshal}/bin/remarshal -i ${path} -if yaml -of json > $out"
      )
    );
in
{
  options.tokyonight.eza = tokyonight.mkTargetOptions "eza";

  config = lib.mkIf (cfg.enable && config.programs.eza.enable) {
    programs.eza.theme = fromYaml "${config.tokyonight.package}/extras/eza/tokyonight_${cfg.style}.yml";
  };
}

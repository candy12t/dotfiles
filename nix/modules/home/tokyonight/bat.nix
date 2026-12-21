{ config, lib, ... }:
let
  tokyonight = import ./lib.nix { inherit config lib; };
  cfg = config.tokyonight.bat;
  themeName = "tokyonight_${cfg.style}";
in
{
  options.tokyonight.bat = tokyonight.mkTargetOptions "bat";

  config = lib.mkIf (cfg.enable && config.programs.bat.enable) {
    programs.bat = {
      config.theme = themeName;
      themes.${themeName} = {
        src = config.tokyonight.package;
        file = "extras/sublime/${themeName}.tmTheme";
      };
    };
  };
}

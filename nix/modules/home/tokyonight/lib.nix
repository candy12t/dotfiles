{ config, lib }:
let
  global = config.tokyonight;
in
rec {
  styleType = lib.types.enum [
    "night"
    "moon"
    "storm"
    "day"
  ];

  paletteOf =
    style: (lib.importTOML "${global.package}/extras/helix/tokyonight_${style}.toml").palette;

  paletteOption =
    style:
    lib.mkOption {
      type = lib.types.attrsOf lib.types.str;
      readOnly = true;
      default = paletteOf style;
      defaultText = lib.literalMD "colors of the selected style";
    };

  mkTargetOptions = name: {
    enable = lib.mkOption {
      type = lib.types.bool;
      default = global.enable;
      defaultText = lib.literalExpression "config.tokyonight.enable";
      description = "Whether to enable tokyonight for ${name}.";
    };
    style = lib.mkOption {
      type = styleType;
      default = global.style;
      defaultText = lib.literalExpression "config.tokyonight.style";
    };
    palette = paletteOption config.tokyonight.${name}.style;
  };
}

{ pkgs, ... }:
{
  _module.args.tokyonightSrc = pkgs.fetchFromGitHub {
    owner = "folke";
    repo = "tokyonight.nvim";
    rev = "590951094a8f0b422b17c45788500fd719de86aa";
    sha256 = "sha256-3ElLJIfDoV+/OwG+d/KGFOEiY2AfPm5X/7Rm3TwadUM=";
  };
}

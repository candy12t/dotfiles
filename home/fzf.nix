{
  config,
  pkgs,
  tokyonightSrc,
  ...
}:
let
  tokyonightFzfOpts = pkgs.runCommand "tokyonight-moon-fzf-opts" { } ''
    FZF_DEFAULT_OPTS=
    . ${tokyonightSrc}/extras/fzf/tokyonight_moon.sh
    printf '%s\n' "$FZF_DEFAULT_OPTS" > $out
  '';
in
{
  home.packages = with pkgs; [
    fd
    ripgrep
  ];

  programs.fzf = {
    enable = true;
    enableZshIntegration = true;
    defaultCommand = "rg --files --sort-files --hidden --column --line-number --no-heading --smart-case -g '!{.git,node_modules}/*'";
    defaultOptions = [
      "--height 60%"
      "--reverse"
    ];
  };

  xdg.configFile."fzf/tokyonight_moon".source = tokyonightFzfOpts;

  home.sessionVariables.FZF_DEFAULT_OPTS_FILE = "${config.xdg.configHome}/fzf/tokyonight_moon";
}

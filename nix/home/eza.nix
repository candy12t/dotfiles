{
  home.sessionVariables = {
    EZA_CONFIG_DIR = "$HOME/.config/eza";
  };

  programs.eza = {
    enable = true;
    enableZshIntegration = false;
  };
}

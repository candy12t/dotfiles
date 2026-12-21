{ config, pkgs, ... }:
{
  xdg.configFile."nvim" = {
    source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/dotfiles/config/nvim";
    recursive = false;
  };
  xdg.configFile."efm-langserver" = {
    source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/dotfiles/config/efm-langserver";
    recursive = false;
  };

  home.packages = with pkgs; [
    # lsp
    efm-langserver
    gopls
    lua-language-server
    nil

    # formatter
    gofumpt
    stylua
    nixfmt
    clang-tools
  ];

  programs.neovim = {
    enable = true;
    defaultEditor = true;
    package = pkgs.neovim-unwrapped;
    withNodeJs = false;
    withPython3 = false;
    withRuby = false;
    sideloadInitLua = true;
    plugins = [
      (pkgs.vimPlugins.nvim-treesitter.withPlugins (
        p: with p; [
          bash
          c
          comment
          css
          diff
          dockerfile
          git_config
          gitcommit
          gitignore
          go
          gomod
          gosum
          html
          java
          javascript
          json
          lua
          make
          markdown
          markdown_inline
          nix
          proto
          python
          ruby
          rust
          sql
          terraform
          toml
          tsx
          typescript
          typespec
          vim
          yaml
        ]
      ))
    ];
  };
}

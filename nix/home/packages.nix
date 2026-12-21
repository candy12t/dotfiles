{ inputs, pkgs, ... }:
{
  home.packages = with pkgs; [
    bash
    curl
    docker
    docker-buildx
    doggo
    gh
    ghq
    gnumake
    # herdr
    htop
    jq
    leaf-markdown-viewer
    lima
    lua
    mo-viewer
    mycli
    mysql84
    nb
    openssl
    unzip
    w3m

    # 別 flake の package 出力を参照
    inputs.llm-agents.packages.${pkgs.stdenv.hostPlatform.system}.claude-code
    inputs.kanade.packages.${pkgs.stdenv.hostPlatform.system}.default

    # nixpkgs 未提供のパッケージ（ローカル derivation）
    (pkgs.callPackage ../pkgs/xidgen { })

    # font
    hackgen-nf-font

    # # misc
    # ffmpeg
    # yt-dlp
  ];
}

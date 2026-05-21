{ pkgs, ... }:

{
  virtualisation.docker.enable = true;

  environment.systemPackages = with pkgs; [
    git
    gcc
    gnumake
    pkg-config
    # android-studio
    docker
    wget
    python3
    python3Packages.pip
    nodejs
    bun
    rustc
    cargo
    rustup
    php
    phpPackages.composer
    vscode
  ];
}
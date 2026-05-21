{ config, pkgs, ... }:

{
  home.username = "zeigadis";
  home.homeDirectory = "/home/zeigadis";

  imports = [
    ./hyprland.nix
  ];

  home.stateVersion = "25.11";

  programs.home-manager.enable = true;
}
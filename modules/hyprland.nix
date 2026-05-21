{ pkgs, ... }:

{
  programs.hyprland.enable = true;

  environment.systemPackages = with pkgs; [
    waybar
    wofi
    kitty
    hyprpaper
    swaynotificationcenter
    hyprlock
    hypridle
  ];
}
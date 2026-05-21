{ config, pkgs, ... }:

{
  users.users.zeigadis = {
    isNormalUser = true;
    description = "Zeigadis";
    extraGroups = [ "wheel" "docker" ];
  };

  users.defaultUserShell = pkgs.zsh;

  programs.zsh = {
    enable = true;
    ohMyZsh = {
      enable = true;
      theme = "powerlevel10k/powerlevel10k";
      plugins = [ "git" "docker" "sudo" "history" ];
      custom = "${pkgs.zsh-powerlevel10k}/share/zsh-powerlevel10k";
    };
  };

  environment.systemPackages = with pkgs; [
    zsh-powerlevel10k
  ];

  environment.variables = {
    EDITOR = "code --wait";
    VISUAL = "code --wait";
    TERMINAL = "kitty";
    BROWSER = "google-chrome";
    NIXOS_OZONE_WL = "1";
    XDG_CURRENT_DESKTOP = "Hyprland";
    XDG_SESSION_TYPE = "wayland";
  };
}

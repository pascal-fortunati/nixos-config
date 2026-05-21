{ config, pkgs, ... }:

{
  # configuration nix.conf
  nix = {
    settings = {
      http2 = false;
      download-buffer-size = 134217728;
    };
  };

  # Activate Flakes
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "nixos"; # Define your hostname.
  # networking.wireless.enable = true; # Active la prise en charge sans fil via wpa_supplicant.

  # Désactiver la mise en réseau
  networking.networkmanager.enable = false;

  # Désactivation du DHCP
  networking.useDHCP = false;
  networking.interfaces.enp0s3.useDHCP = true;
  networking.interfaces.enp0s8.useDHCP = false;

  # Interface réseau
  networking.interfaces.enp0s8.ipv4.addresses = [
    {
      address = "192.168.56.10";
      prefixLength = 24;
    }
  ];

  # DNS Cloudflare
  networking.nameservers = [
    "1.1.1.1"
    "1.0.0.1"
  ];

  # Définissez votre fuseau horaire.
  time.timeZone = "Europe/Paris";

  # Sélectionnez les propriétés d'internationalisation.
  i18n.defaultLocale = "fr_FR.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "fr_FR.UTF-8";
    LC_IDENTIFICATION = "fr_FR.UTF-8";
    LC_MEASUREMENT = "fr_FR.UTF-8";
    LC_MONETARY = "fr_FR.UTF-8";
    LC_NAME = "fr_FR.UTF-8";
    LC_NUMERIC = "fr_FR.UTF-8";
    LC_PAPER = "fr_FR.UTF-8";
    LC_TELEPHONE = "fr_FR.UTF-8";
    LC_TIME = "fr_FR.UTF-8";
  };

  # Configurer le clavier dans X11
  services.xserver.xkb = {
    layout = "fr";
    variant = "";
  };

  # Configurer le clavier de la console
  console.keyMap = "fr";

  # VirtualBox guest additions
  virtualisation.virtualbox.guest.enable = true;

  # Autorisation des packages non free
  nixpkgs.config.allowUnfree = true;

  # Activation du SSH avec Settings
  services.openssh.enable = true;
  services.openssh.settings = {
    PasswordAuthentication = true;
    PermitRootLogin = "yes";
  };

  # Version du système
  system.stateVersion = "25.11";

}
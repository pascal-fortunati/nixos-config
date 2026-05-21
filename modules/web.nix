{ pkgs, ... }:

{
  services.nginx.enable = true;

  services.nginx.virtualHosts."localhost" = {
    root = "/var/www";
  };
}
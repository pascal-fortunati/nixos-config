{
  description = "Zeigadis NixOS config";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.11";

    home-manager = {
      url = "github:nix-community/home-manager/release-25.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, home-manager }:
  let
    system = "x86_64-linux";
  in {
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      inherit system;

      modules = [

        # système principal
        ./configuration.nix

        # hardware VM
        ./hardware-configuration.nix

        # modules système
        ./modules/dev.nix
        ./modules/gaming.nix
        ./modules/web.nix
        ./modules/hyprland.nix
        ./modules/desktop.nix
        ./modules/users.nix

        # home-manager intégré
        home-manager.nixosModules.home-manager
        {
          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;

          home-manager.users.zeigadis = import ./home/default.nix;
        }
      ];
    };
  };
}
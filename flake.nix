{
  description = "andy3dworld KDE Ricing config";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    plasma-themes = {
      url = "github:EliverLara/Nordic-kde";
      flake = false;
    };
    # Add more theme repos as needed
  };

  outputs = { self, nixpkgs, home-manager, plasma-themes, ... }@inputs:
  let
    system = "x86_64-linux";
    pkgs = nixpkgs.legacyPackages.${system};
    lib = nixpkgs.lib;
  in {
    nixosConfigurations.desktop = nixpkgs.lib.nixosSystem {
      system = system;
      modules = [
        ({ pkgs, ... }: {
          imports = [./hosts/desktop/configuration.nix];
          nixpkgs.config.allowUnfree = true;
        })
        home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.sharedModules = [ ./home/home.nix ];
          }
      ];
    };
  };
}
### NOTES ###
# sudo nix flake update
# sudo nixos-rebuild switch
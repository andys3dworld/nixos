{
  description = "andy3dworld multi-host NixOS config";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
  };

  outputs = { self, nixpkgs, ... }@inputs:
    let
      mkHost = hostPath:
        nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          specialArgs = { inherit inputs; };
          modules = [ hostPath ];
        };
    in {
      nixosConfigurations = {
        gaming = mkHost ./hosts/gaming/configuration.nix;
        #desktop = mkHost ./hosts/desktop/configuration.nix;
        #server = mkHost ./hosts/server/configuration.nix;
      };
    };
}
# sudo nix flake update
# sudo nixos-rebuild switch --flake .#gaming-pc
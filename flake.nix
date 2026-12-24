{
  description = "andy3dworld multi-host NixOS config";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    home-manager.url = "github:nix-community/home-manager/release-26.11";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
    hermes-agent.url = "github:NousResearch/hermes-agent";
    plasma-manager = {
      url = "github:nix-community/plasma-manager";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.home-manager.follows = "home-manager";
    };
  };

  outputs = { nixpkgs, home-manager, hermes-agent, plasma-manager, ... }:
    let
      mkHost = { system, hostPath, enableHomeManager ? true }:
        nixpkgs.lib.nixosSystem {
          inherit system;
          modules = [
            hostPath
            hermes-agent.nixosModules.default
          ] ++ nixpkgs.lib.optionals enableHomeManager [
            home-manager.nixosModules.home-manager
            {
              home-manager.useGlobalPkgs = true;
              home-manager.useUserPackages = true;
              home-manager.sharedModules = [ plasma-manager.homeModules.plasma-manager ];
              # All homelab hosts intentionally share the same account.
              home-manager.users.user = import ./home/home.nix;
            }
          ];
        };
    in {
      nixosConfigurations = {
        gaming = mkHost {
          system = "x86_64-linux";
          hostPath = ./hosts/gaming/configuration.nix;
        };

        # Requires hosts/desktop/hardware-configuration.nix from the target machine.
        desktop = mkHost {
          system = "x86_64-linux";
          hostPath = ./hosts/desktop/configuration.nix;
        };

        # Add hosts/server/hardware-configuration.nix before building this target.
        server = mkHost {
          # Change to "aarch64-linux" if the server hardware is ARM-based.
          system = "x86_64-linux";
          hostPath = ./hosts/server/configuration.nix;
          enableHomeManager = false;
        };

        backup-server = mkHost {
          system = "x86_64-linux";
          hostPath = ./hosts/backup-server/configuration.nix;
          enableHomeManager = false;
        };
      };
    };
}
# sudo nix flake update
# sudo nixos-rebuild switch --flake .#gaming

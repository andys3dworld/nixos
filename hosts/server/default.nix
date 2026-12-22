{ config, pkgs, ... }:

{
  imports = [
    # Add this file after generating it on the server hardware.
    ./hardware-configuration.nix
    ../../modules/base.nix
    # ../../modules/ai-tools.nix
    # ../../modules/amd-rocm.nix
    # ../../modules/nvidia.nix
  ];

  networking.hostName = "nixos-server";

  services.openssh.enable = true;
  networking.firewall.allowedTCPPorts = [ 22 ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  system.stateVersion = "26.11";
}

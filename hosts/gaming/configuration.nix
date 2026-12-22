{ config, pkgs, ... }:

{
  imports =
    [
      ./hardware-configuration.nix
      ../../modules/nvidia.nix
      ../../modules/base.nix
      ../../modules/desktop.nix
      ../../modules/gaming.nix
      ../../modules/dev-tools.nix
      ../../modules/ai-tools.nix
    ];
  
  # Bootloader
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Networking
  networking.hostName = "nixos-gaming";

  system.stateVersion = "26.11"; # Did you read the comment?
}

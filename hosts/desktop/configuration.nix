{ config, pkgs, ... }:

{
  imports =
    [
      ./hardware-configuration.nix
      ../../modules/base.nix
      ../../modules/desktop.nix
      ../../modules/amd-rocm.nix
      ../../modules/ai-tools.nix
      ../../modules/gaming.nix
      ../../modules/dev-tools.nix
    ];
  
  # Bootloader
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Networking
  networking.hostName = "nixos-desktop";

  # Select the local LLM backend for this host's AMD GPU.
  services.ollama.package = pkgs.ollama-rocm;

  system.stateVersion = "26.11"; # Did you read the comment?
}

{ config, pkgs, ... }:

{
  imports = [
    # Add this file after generating it on the server hardware.
    ./hardware-configuration.nix
    ../../modules/base.nix
    ../../modules/virtualisation.nix
    # ../../modules/ai-tools.nix
    # ../../modules/amd-rocm.nix
    # ../../modules/nvidia.nix
  ];

  networking.hostName = "nixos-server";
  networking.useDHCP = false;
  networking.interfaces.eno1 = {
    useDHCP = false;
    ipv4.addresses = [{
      address = "192.168.10.202";
      prefixLength = 24;
    }];
  };

  networking.defaultGateway = "192.168.10.1";
  networking.nameservers = [ "192.168.10.225" "192.168.10.1" ];

  programs.git.enable = true;
  programs.vim.enable = true;

  # Allow the shared account to administer local libvirt virtual machines.
  users.users.user.extraGroups = [ "libvirtd" ];
  
  services.openssh.enable = true;
  networking.firewall.allowedTCPPorts = [ 22 ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  system.stateVersion = "26.11";
}

{ config, lib, pkgs, ... }:

{
  # Generate this machine's hardware file after installing NixOS. It is picked
  # up automatically when present; never reuse the file from hosts/server.
  imports = [ ../../modules/base.nix ]
    ++ lib.optional (builtins.pathExists ./hardware-configuration.nix)
      ./hardware-configuration.nix;

  networking.hostName = "nixos-backup";
  networking.useDHCP = false;

  # Adjust the interface name if the new machine does not call its wired NIC
  # eno1. The address is reserved for this backup host on the homelab LAN.
  networking.interfaces.eno1 = {
    useDHCP = false;
    ipv4.addresses = [{
      address = "192.168.10.203";
      prefixLength = 24;
    }];
  };

  networking.defaultGateway = "192.168.10.1";
  networking.nameservers = [ "192.168.10.225" "192.168.10.1" ];

  # ZFS needs a stable, unique host ID for pool imports and remote replication.
  # Keep this different from every other ZFS host on the network.
  networking.hostId = "b3c4d5e6";
  boot.supportedFilesystems = [ "zfs" ];
  services.zfs.autoScrub = {
    enable = true;
    interval = "monthly";
  };
  services.zfs.trim.enable = true;

  # This host is intentionally CLI-only. Docker is enabled by base.nix for the
  # other homelab systems, but is not needed on this backup appliance.
  virtualisation.docker.enable = false;

  programs.git.enable = true;
  programs.vim.enable = true;

  services.openssh.enable = true;
  networking.firewall.allowedTCPPorts = [ 22 ];

  # Cockpit provides the web console; cockpit-zfs adds pool, dataset,
  # snapshot, disk, scrub, and resilver management.
  services.cockpit = {
    enable = true;
    openFirewall = true;
    plugins = [ pkgs.cockpit-zfs ];
    allowed-origins = [
      "https://192.168.10.203:9090"
      "http://192.168.10.203:9090"
    ];
  };

  environment.systemPackages = with pkgs; [
    rsync
    zfs
  ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  system.stateVersion = "26.11";
}

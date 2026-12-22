# BASE packages and modules, CLI only, generic across all hosts
{ config, pkgs, ... }:

{
  virtualisation.docker.enable = true;
  networking.networkmanager.enable = true;
  
  nixpkgs.config.allowUnfree = true;

  # Shared homelab user used by the Home Manager configuration.
  users.users.user = {
    isNormalUser = true;
    extraGroups = [ "networkmanager" "wheel" "docker" "video" ];
  };

  # Shared locale and keyboard settings.
  time.timeZone = "Europe/London";
  i18n.defaultLocale = "en_GB.UTF-8";
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_GB.UTF-8";
    LC_IDENTIFICATION = "en_GB.UTF-8";
    LC_MEASUREMENT = "en_GB.UTF-8";
    LC_MONETARY = "en_GB.UTF-8";
    LC_NAME = "en_GB.UTF-8";
    LC_NUMERIC = "en_GB.UTF-8";
    LC_PAPER = "en_GB.UTF-8";
    LC_TELEPHONE = "en_GB.UTF-8";
    LC_TIME = "en_GB.UTF-8";
  };
  console.keyMap = "uk";
  services.xserver.xkb = {
    layout = "gb";
    variant = "";
  };

  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  environment.systemPackages = with pkgs; [
    p7zip                    # 7zip support
    unzip                    # File unzipping
    cabextract               # CAB file extractor
    docker                   # Docker
    docker-compose           # Docker compose
    nmap                     # Network tools
    gh                       # Github CLI
  ];

  security.rtkit.enable = true; # Real Time scheduling, pulse audio etc
}

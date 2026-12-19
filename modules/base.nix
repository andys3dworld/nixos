# BASE packages and modules, CLI only, generic across all hosts
{ config, pkgs, ... }:

{
  virtualisation.docker.enable = true;
  
  nixpkgs.config.allowUnfree = true;

  environment.systemPackages = with pkgs; [
    p7zip                    # 7zip support
    unzip                    # File unzipping
    cabextract               # CAB file extractor
    docker                   # Docker
    docker-compose           # Docker compose
    nmap                     # Network tools
  ];

  security.rtkit.enable = true; # Real Time scheduling, pulse audio etc
}

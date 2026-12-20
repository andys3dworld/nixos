# DESKTOP packages and modules
{ config, pkgs, ... }:

{
  services.xserver.enable = true;
  services.desktopManager.plasma6.enable = true;
  services.displayManager.sddm.enable = true;
  programs.firefox.enable = true;

  environment.systemPackages = with pkgs; [
    discord                  # Discord
    jamesdsp                 # DSP tuning
    solaar                   # Logitech unify software
    proton-vpn               # Proton VPN
    tor                      # TOR backend
    tor-browser              # TOR Web Browser
  ];

  # Enable Logitech wireless recievers
  hardware.logitech.wireless.enable = true;

  # Open RGB for lighting control
  services.hardware.openrgb = { 
    enable = true; 
    package = pkgs.openrgb-with-all-plugins; 
    motherboard = "intel"; 
    server.port = 6742; 
  };
}

# DESKTOP packages and modules
{ config, pkgs, ... }:

let
  # Reuse the desktop wallpaper for SDDM.  The wallpaper must live in the
  # Nix store; SDDM cannot reliably read a path from a user's home directory.
  vaporwaveLoginBackground = pkgs.runCommand "vaporwave-login-background" { } ''
    cp ${../home/assets/vaporwave-hacker.svg} $out
  '';

  # Breeze supports a theme.conf.user overlay, so we can customize the
  # background without copying or maintaining the whole upstream theme.
  vaporwaveSddmTheme = pkgs.writeTextDir "share/sddm/themes/breeze/theme.conf.user" ''
    [General]
    background=${vaporwaveLoginBackground}
  '';
in

{
  services.xserver.enable = true;
  services.desktopManager.plasma6.enable = true;
  services.displayManager.sddm = {
    enable = true;
    theme = "breeze";
    extraPackages = [ vaporwaveSddmTheme ];
  };
  programs.firefox.enable = true;

  environment.systemPackages = with pkgs; [
    discord                  # Discord
    jamesdsp                 # DSP tuning
    solaar                   # Logitech unify software
    proton-vpn               # Proton VPN
    tor                      # TOR backend
    tor-browser              # TOR Web Browser
    # Install the overlay where SDDM can discover it alongside the Breeze theme.
    vaporwaveSddmTheme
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

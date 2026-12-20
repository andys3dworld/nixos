# GAMING packages and modules
{ config, pkgs, ... }:

{
  programs.firefox.enable = true;

  # Eneable gpu support
  hardware.graphics = {
    enable = true;
    enable32Bit = true; # Crucial for 32-bit Steam games / Wine
  };

  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true; 
    dedicatedServer.openFirewall = true; 
    localNetworkGameTransfers.openFirewall = true; 
  };
  hardware.steam-hardware.enable = true;

  environment.sessionVariables = {
    STEAM_EXTRA_COMPAT_TOOLS_PATHS = "\${HOME}/.steam/root/compatibilitytools.d";
  };

  environment.systemPackages = with pkgs; [
    lutris                   # Lutris
    bottles                  # WINE bottles
    winePackages.stable      # WINE
    winetricks               # WINE tricks
    protonup-ng              # Proton-GE manager (Run 'protonup' in terminal to fetch custom gaming layers)
    mangohud                 # On-screen FPS/hardware overlay
    goverlay                 # GUI layout tool for MangoHud
    limo                     # Mod manager compatible with nexus mods
    melonloader-installer    # Modding unity games
    heroic                   # Heroic games launcher for EPIC GOG
    steam-run                # STEAM command runner
  ];

  programs.gamemode.enable = true; # Game mode dynamic resourcing

  # Allocation tweak required by modern anti-cheat engine hooks and heavy titles
  boot.kernel.sysctl = {
    "vm.max_map_count" = 2147483642; 
  };
}

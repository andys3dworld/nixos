# KDE packages and modules
{ config, pkgs, ... }:

{
  # Enable Plasma 6
  services.xserver.enable = true;
  services.xserver.displayManager.sddm.enable = true;
  services.xserver.desktopManager.plasma6.enable = true;

  # Wayland session
  services.xserver.desktopManager.plasma6.wayland = true;

  # Essential packages
  environment.systemPackages = with pkgs; [
    plasma6.packages.plasma-browser-integration
    plasma6.packages.kde-gtk-config
    plasma6.packages.kwin
    plasma6.packages.kvantum
    plasma6.packages.kvantum-qt5
    plasma6.packages.kvantum-qt6
    plasma6.packages.kdeconnect
    plasma6.packages.plasma-workspace
    plasma6.packages.systemsettings
    plasma6.packages.konsole
    plasma6.packages.dolphin
    plasma6.packages.kwrite
    plasma6.packages.firefox
    # Ricing tools
    plasma6.packages.latte-dock
    plasma6.packages.krohnkite
    plasma6.packages.bismuth
  ];

  # KDE Global config via systemd user services
  systemd.user.services.plasma-config = {
    description = "Apply KDE Plasma configuration";
    wantedBy = [ "plasma-workspace.target" ];
    serviceConfig = {
      Type = "oneshot";
      Environment = [ "DISPLAY=:0" ];
    };
    script = ''
      ${pkgs.plasma6.packages.kwriteconfig6}/bin/kwriteconfig6 \
        --file kdeglobals --group General --key Font "Noto Sans,10,-1,5,50,0,0,0,0,0"
      ${pkgs.plasma6.packages.kwriteconfig6}/bin/kwriteconfig6 \
        --file kdeglobals --group General --key Fixed "JetBrains Mono,10,-1,5,50,0,0,0,0,0"
      ${pkgs.plasma6.packages.plasma-apply-colorscheme}/bin/plasma-apply-colorscheme Nordic
      ${pkgs.plasma6.packages.kvantummanager}/bin/kvantummanager --set Nordic
    '';
  };

  # Enable PipeWire
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    jack.enable = true;
  };
  security.rtkit.enable = true;
}
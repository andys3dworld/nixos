# THEMING customisations
{ config, pkgs, ... }:

let
  # Custom theme package
  nordic-theme = pkgs.stdenv.mkDerivation {
    name = "nordic-kde-theme";
    src = pkgs.fetchFromGitHub {
      owner = "EliverLara";
      repo = "Nordic-kde";
      rev = "v4.0";
      sha256 = "sha256-...";
    };
    dontBuild = true;
    installPhase = ''
      mkdir -p $out/share/plasma/look-and-feel
      cp -r Nordic $out/share/plasma/look-and-feel/
    '';
  };

  catppuccin-theme = pkgs.fetchFromGitHub {
    owner = "catppuccin";
    repo = "kde";
    rev = "v1.0.0";
    sha256 = "sha256-...";
  };

  kvantum-themes = pkgs.kvantum.override {
    themes = with pkgs; [
      kvantum-theme-nordic
      kvantum-theme-catppuccin
      kvantum-theme-gruvbox
      kvantum-theme-tokyonight
    ];
  };

in {
  environment.systemPackages = [ nordic-theme catppuccin-theme kvantum-themes ];

  # Apply theme via systemd user service
  systemd.user.services.apply-theme = {
    description = "Apply KDE Global Theme";
    wantedBy = [ "plasma-workspace.target" ];
    after = [ "plasma-workspace.target" ];
    serviceConfig = {
      Type = "oneshot";
      Environment = [ "DISPLAY=:0" "DBUS_SESSION_BUS_ADDRESS=unix:path=/run/user/1000/bus" ];
    };
    script = ''
      ${pkgs.plasma6.packages.plasma-apply-lookandfeel}/bin/plasma-apply-lookandfeel -a "Nordic"
    '';
  };
}
{ config, pkgs, ... }:

{
  home.username = "user";
  home.homeDirectory = "/home/user";
  home.stateVersion = "26.11";

  # Enable programs
  programs.git.enable = true;
  programs.vim.enable = true;
  programs.zsh.enable = true;
  programs.bash.enable = true;

  # Fonts
  fonts.fonts = with pkgs; [
    noto-fonts
    noto-fonts-emoji
    ttf-jetbrains-mono
    ttf-firacode-nerd
    ttf-cascadia-code-nerd
  ];

  # Plasma config files
  home.file.".config/kdeglobals" = {
    source = ./plasma/kdeglobals;
  };

  home.file.".config/kwinrc" = {
    source = ./plasma/kwinrc;
  };

  home.file.".config/kvantum/kvantum.kvconfig" = {
    source = ./plasma/kvantum.kvconfig;
  };

  # Plasma applets layout
  home.file.".config/plasma-org.kde.plasma.desktop-appletsrc" = {
    source = ./plasma/plasma-appletsrc;
  };

  # Color schemes
  home.file.".local/share/color-schemes/Nordic.colors".source = ./plasma/colors/Nordic.colors;
  home.file.".local/share/color-schemes/Catppuccin-Mocha.colors".source = ./plasma/colors/Catppuccin-Mocha.colors;
  home.file.".local/share/color-schemes/Gruvbox-Dark.colors".source = ./plasma/colors/Gruvbox-Dark.colors;
  home.file.".local/share/color-schemes/Tokyo-Night.colors".source = ./plasma/colors/Tokyo-Night.colors;

  # KWin scripts
  home.file.".local/share/kwin/scripts/krohnkite" = {
    source = ./plasma/kwin/krohnkite;
    recursive = true;
  };

  # Latte dock layouts
  home.file.".local/share/latte/layouts/my-layout.layout.latte" = {
    source = ./plasma/latte/my-layout.layout.latte;
  };

  # Environment variables
  home.sessionVariables = {
    QT_QPA_PLATFORMTHEME = "kde";
    QT_STYLE_OVERRIDE = "kvantum";
    EDITOR = "nvim";
    VISUAL = "nvim";
  };

  # Packages
  home.packages = with pkgs; [
    neovim
    btop
    fastfetch
    fd
    ripgrep
    fzf
    zoxide
    direnv
    # Ricing tools
    plasma6.packages.plasmastyle
  ];
}
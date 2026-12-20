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
  programs.fzf.enable = true;
  programs.zoxide.enable = true;
  programs.direnv.enable = true;

  programs.starship = {
    enable = true;
    enableZshIntegration = true;
    enableBashIntegration = true;
    settings = {
      add_newline = false;
      format = "$directory$git_branch$git_status$character";
      character = {
        success_symbol = "[❯](bold #2bf5ff)";
        error_symbol = "[❯](bold #ff4fd8)";
      };
      directory = {
        style = "bold #b66cff";
        truncation_length = 3;
      };
      git_branch = {
        format = "[$branch]($style) ";
        style = "bold #ff9d5c";
      };
      git_status.style = "bold #ff4fd8";
    };
  };

  programs.kitty = {
    enable = true;
    settings = {
      background = "#080014";
      foreground = "#d8faff";
      selection_background = "#4a1d72";
      selection_foreground = "#ffffff";
      cursor = "#2bf5ff";
      cursor_text_color = "#080014";
      color0 = "#120a20";
      color1 = "#ff4f8b";
      color2 = "#54f28a";
      color3 = "#ffcf5c";
      color4 = "#638bff";
      color5 = "#d05cff";
      color6 = "#2bf5ff";
      color7 = "#d8faff";
      color8 = "#45345f";
      color9 = "#ff76aa";
      color10 = "#8dffb5";
      color11 = "#ffe59b";
      color12 = "#91aaff";
      color13 = "#ed9aff";
      color14 = "#87ffff";
      color15 = "#ffffff";
      font_size = 11;
      window_padding_width = 12;
      confirm_os_window_close = 0;
    };
  };

  programs.plasma = {
    enable = true;
    workspace = {
      lookAndFeel = "org.kde.breezedark.desktop";
      iconTheme = "Papirus-Dark";
      wallpaper = "${config.home.homeDirectory}/.local/share/wallpapers/vaporwave-hacker.svg";
    };
    fonts.general = {
      family = "monospace";
      pointSize = 11;
    };
    panels = [
      {
        location = "bottom";
        height = 34;
        widgets = [
          "org.kde.plasma.kickoff"
          "org.kde.plasma.icontasks"
          "org.kde.plasma.panelspacer"
          "org.kde.plasma.systemtray"
          "org.kde.plasma.digitalclock"
        ];
      }
    ];
    hotkeys.commands."launch-kitty" = {
      name = "Launch Kitty";
      key = "Meta+Alt+T";
      command = "kitty";
    };
    kwin = {
      edgeBarrier = 0;
      cornerBarrier = false;
    };
  };

  home.file.".local/share/wallpapers/vaporwave-hacker.svg".source = ./assets/vaporwave-hacker.svg;

  # Environment variables
  home.sessionVariables = {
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
    papirus-icon-theme
    # noto-fonts
    # noto-fonts-emoji
    # ttf-jetbrains-mono
    # ttf-firacode-nerd
    # ttf-cascadia-code-nerd
  ];
}

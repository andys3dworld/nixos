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
    # noto-fonts
    # noto-fonts-emoji
    # ttf-jetbrains-mono
    # ttf-firacode-nerd
    # ttf-cascadia-code-nerd
  ];
}

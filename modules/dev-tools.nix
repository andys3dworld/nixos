# DEV packages and modules
{ config, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    rpi-imager               # Raspberry pi imager
    lufus                    # RUFUS usb imager port 
    vscode                   # VSCODE
  ];
}

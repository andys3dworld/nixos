# NVIDIA GPU packages and modules
{ config, pkgs, ... }:

{
  services.xserver.videoDrivers = [ "nvidia" ]; # Tell the Xserver/Wayland compositors to use Nvidia

  hardware.nvidia = {
    modesetting.enable = true; # Modesetting is required for Wayland compositors to work properly
    powerManagement.enable = false; # Nvidia power management. Experimental, but can prevent issues waking up from sleep
    powerManagement.finegrained = false; # Fine-grained power management. Turns off GPU when not in use (experimental, mostly laptop-specific)
    open = true; # NVidia opensource kernel module, Turing architectures and newer (GTX 1660 / RTX 20-series and up)
    nvidiaSettings = true; # Enable the Nvidia settings menu (nvidia-settings command)
    package = config.boot.kernelPackages.nvidiaPackages.stable; # Choose the driver package (stable is recommended for most setups)
  };

  # Force Wayland tools to recognize the Nvidia driver (helps fix flickering/black screens)
  environment.sessionVariables = {
    LIBVA_DRIVER_NAME = "nvidia";
    GBM_BACKEND = "nvidia-drm";
    __GLX_VENDOR_LIBRARY_NAME = "nvidia";
  };

  hardware.nvidia-container-toolkit.enable = true;

}
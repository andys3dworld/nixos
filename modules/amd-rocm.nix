# AMD GPU (RX 5700 XT / gfx1010) graphics + ROCm compute module
{ config, pkgs, ... }:

{
  services.xserver.videoDrivers = [ "amdgpu" ];

  hardware.amdgpu = {
    initrd.enable = true;   # Load amdgpu early in initrd
    opencl.enable = true;   # OpenCL support via ROCm/Mesa stack
  };

  hardware.graphics = {
    enable = true;
    enable32Bit = true;
    extraPackages = with pkgs; [
      rocmPackages.clr.icd # ROCm OpenCL ICD loader
    ];
  };

  # Optional: symlink HIP where some ROCm-aware tools expect /opt/rocm
  systemd.tmpfiles.rules = [
    "L+ /opt/rocm/hip - - - - ${pkgs.rocmPackages.clr}"
  ];

  environment.systemPackages = with pkgs; [
    clinfo
    rocmPackages.rocminfo
  ];

  # Only set globally if a specific workload requires it; per-service/per-app is safer:
  # environment.variables.HSA_OVERRIDE_GFX_VERSION = "10.3.0";
}
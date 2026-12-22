{ pkgs, ... }:

{
  # QEMU/KVM managed through libvirt. The host hardware configuration already
  # loads kvm-intel; libvirt provides the daemon and its default NAT network.
  virtualisation.libvirtd.enable = true;

  services.cockpit = {
    enable = true;
    openFirewall = true;
    plugins = [ pkgs.cockpit-machines ];
  };

  environment.systemPackages = with pkgs; [
    virt-install
    virt-viewer
  ];
}

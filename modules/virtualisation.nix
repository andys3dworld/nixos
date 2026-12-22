{ pkgs, ... }:

{
  # QEMU/KVM managed through libvirt. The host hardware configuration already
  # loads kvm-intel; libvirt provides the daemon and its default NAT network.
  virtualisation.libvirtd.enable = true;
  virtualisation.libvirtd.dbus.enable = true;

  # The Cockpit Machines plugin reaches libvirt through this system service.
  # Grant its service account the same libvirt access as the Cockpit user.
  users.users.libvirtdbus.extraGroups = [ "libvirtd" ];
  
  services.cockpit = {
    enable = true;
    openFirewall = true;
    plugins = [ pkgs.cockpit-machines ];
    allowed-origins = [ "http://192.168.10.202:9090" ];
    settings.WebService.AllowUnencrypted = true;
  };

  environment.systemPackages = with pkgs; [
    virt-manager
    virt-viewer
  ];
}

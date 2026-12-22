{ pkgs, ... }:

{
  # QEMU/KVM managed through libvirt. The host hardware configuration already
  # loads kvm-intel; libvirt provides the daemon and its default NAT network.
  virtualisation.libvirtd.enable = true;
  virtualisation.libvirtd.dbus.enable = true;

  # Cockpit sessions may not present the libvirtd group to Polkit reliably.
  # Grant this configured account direct permission to manage libvirt.
  security.polkit.extraConfig = ''
    polkit.addRule(function(action, subject) {
      if (action.id == "org.libvirt.unix.manage" && subject.user == "user") {
        return polkit.Result.YES;
      }
    });
  '';

  services.cockpit = {
    enable = true;
    openFirewall = true;
    plugins = [ pkgs.cockpit-machines ];
    allowed-origins = [ "http://192.168.10.202:9090" ];
    settings.WebService.AllowUnencrypted = true;
  };

  environment.systemPackages = with pkgs; [
    virt-viewer
  ];
}

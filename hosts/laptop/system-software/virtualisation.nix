{ ... }:

{
  # virtual-machine
  programs.virt-manager.enable = true;
  users.groups.libvirtd.members = [ "eray" ];
  virtualisation.libvirtd.enable = true;
  virtualisation.spiceUSBRedirection.enable = true;
}

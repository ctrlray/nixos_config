{ pkgs, ... }:
{
  virtualisation.libvirtd = {
    enable = true;
    qemu = {
      package = pkgs.qemu_kvm; # only builds host-arch targets, smaller/faster to build
      runAsRoot = true; # for security concerns (like attacker breaking out of VM) turn to false
      swtpm.enable = true; # TPM emulation (needed for Windows 11)
    };
  };

  virtualisation.spiceUSBRedirection.enable = true; # USB passthrough in virt-manager

  programs.virt-manager.enable = true; # also enables dconf, which home-manager needs

  users.users.eray.extraGroups = [ "libvirtd" ];
}

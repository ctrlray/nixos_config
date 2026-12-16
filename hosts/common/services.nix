# Services and programs enabled on BOTH machines (what is *installed* is in packages.nix).
{ pkgs, ... }:

{
  # Display manager
  services.displayManager.ly.enable = true;

  # Networking. The tray applet (nm-applet) and eduroam are laptop only: hosts/laptop/.
  networking.networkmanager.enable = true;

  # Shell
  programs.fish.enable = true;
  users.users.eray.shell = pkgs.fish;

  # Authentication keyring (secret service), unlocked at login
  services.gnome.gnome-keyring.enable = true;
  security.pam.services.ly.enableGnomeKeyring = true;

  # dconf (for the dark theme, home-manager needs it)
  programs.dconf.enable = true;

  xdg.portal = {
    enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
    config.common.default = "gtk";
  };

  programs.firefox.enable = true;
  programs.localsend.enable = true;
  programs.obs-studio.enable = true;
  services.hardware.openrgb.enable = true;

  # Virtual machines (virt-manager also enables dconf)
  virtualisation.libvirtd = {
    enable = true;
    qemu = {
      package = pkgs.qemu_kvm; # only builds host-arch targets, smaller/faster to build
      runAsRoot = true; # for security concerns (like attacker breaking out of VM) turn to false
      swtpm.enable = true; # TPM emulation (needed for Windows 11)
    };
  };
  virtualisation.spiceUSBRedirection.enable = true; # USB passthrough in virt-manager
  programs.virt-manager.enable = true;

  # NOTE: anything that belongs to one specific window manager (qtile's X11 tools like
  # picom, clipmenu, feh, i3lock, ...) lives in modules/wm/<wm>.nix.
}

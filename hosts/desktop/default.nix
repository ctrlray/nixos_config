# The desktop. Everything that is the same on both machines is in ../common.nix,
# shared switches (window manager, VPN) are in ../../modules.
{
  config,
  pkgs,
  inputs,
  ...
}:

{
  imports = [
    ../common.nix
    ../../modules
    ./hardware-configuration.nix
    ./system-hardware
    ./system-software
  ];

  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Kernel
  #boot.kernelPackages = pkgs.linuxPackages_latest;
  boot.kernelPackages =
    (import inputs.nixpkgs-kernel {
      system = pkgs.stdenv.hostPlatform.system;
      config.allowUnfree = true;
    }).linuxKernel.packages.linux_7_3;

  networking.hostName = "desktop";

  # Window manager: "qtile", "mango" or "sway" (see modules/wm/default.nix)
  my.wm = "mango";

  # Look (see home/rice/): leave commented = the WM's default (mango: nordic, qtile: ultraviolet, sway: gold).
  my.rice = "rumda";

  # Text sizes (see modules/wm/default.nix).
  my.ui.fontSize = {
    terminal = 18; # kitty, pt
    launcher = 16; # fuzzel / rofi, pt
    bar = 20; # waybar, px
  };

  # i2c: ddcutil / monitor brightness
  users.users."eray".extraGroups = [ "i2c" ];

  system.stateVersion = "26.05";

  # Aliases
  environment.shellAliases = {
    rebuild = "git -C /etc/nixos add -A && sudo nixos-rebuild switch --flake /etc/nixos#desktop";
    share-on = "systemctl --user start sunshine";
    share-off = "systemctl --user stop sunshine";
  };

  # Authentication keyring
  services.gnome.gnome-keyring.enable = true;
  security.pam.services.ly.enableGnomeKeyring = true;
}

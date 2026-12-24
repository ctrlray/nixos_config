# The desktop. Everything it shares with the laptop is in ../common (and home/ for Home Manager);
# this folder only has what is specific to the desktop.
{
  pkgs,
  inputs,
  ...
}:

{
  imports = [
    ../common
    inputs.disko.nixosModules.disko
    ./disko.nix
    ./hardware-configuration.nix
    ./system-hardware
    ./system-software
  ];

  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Kernel (pinned, see flake.nix)
  #boot.kernelPackages = pkgs.linuxPackages_latest;
  boot.kernelPackages =
    (import inputs.nixpkgs-kernel {
      system = pkgs.stdenv.hostPlatform.system;
      config.allowUnfree = true;
    }).linuxKernel.packages.linux_7_3;

  networking.hostName = "desktop";

  # Window manager and rice are shared (hosts/common/default.nix: my.wm, my.rice).
  # To use something else only on this machine, uncomment:
  my.wm = "qtile";
  my.rice = "lagoon";
  my.cursor = "posy";

  # Text sizes (see modules/wm/default.nix). These are also the defaults, written out here
  # so you can compare them with the laptop.
  my.ui = {
    fontSize = {
      terminal = 18; # kitty, pt
      launcher = 16; # fuzzel / rofi, pt
      bar = 20; # waybar, px
    };
    cursorSize = 38; # default for every cursor not listed below
    cursorSizes = {
      adwaita = 38;
      capitaine = 48;
      posy = 48;
    };
  };

  # i2c: ddcutil / monitor brightness
  users.users."eray".extraGroups = [ "i2c" ];

  # /data (see disko.nix): a fresh ext4 volume belongs to root, so hand it to the user
  systemd.tmpfiles.rules = [ "d /data 0700 eray users -" ];

  system.stateVersion = "26.05";
}

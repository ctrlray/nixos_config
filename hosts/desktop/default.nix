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
  # my.wm = "qtile";
  # my.rice = "ultraviolet";

  # Text sizes (see modules/wm/default.nix). These are also the defaults, written out here
  # so you can compare them with the laptop.
  my.ui = {
    fontSize = {
      terminal = 18; # kitty, pt
      launcher = 16; # fuzzel / rofi, pt
      bar = 20; # waybar, px
    };
    cursorSize = 48;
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
}

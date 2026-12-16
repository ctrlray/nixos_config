# The laptop. Everything it shares with the desktop is in ../common (and home/ for Home Manager);
# this folder only has what is specific to the laptop (disk, battery/backlight, eduroam, ssh, ...).
#
# To update the whole system (after changing anything in the repo) just run: rebuild
# (alias below) = git add + nixos-rebuild switch --flake /etc/nixos#laptop
{ pkgs, inputs, ... }:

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

  # Use latest kernel.
  boot.kernelPackages = pkgs.linuxPackages_latest;

  networking.hostName = "laptop"; # Define your hostname.

  # Window manager and rice are shared (hosts/common/default.nix: my.wm, my.rice).
  # To use something else only on this machine, uncomment:
  # my.wm = "sway";
  # my.rice = "nordic";

  # Text sizes (see modules/wm/default.nix): the laptop screen is smaller.
  # The bar is 4 smaller than on the desktop (20); its height, icons and spacing scale with it.
  my.ui = {
    fontSize = {
      terminal = 14; # kitty, pt
      launcher = 14; # fuzzel / rofi / tofi, pt
      bar = 16; # waybar, px
    };
    cursorSize = 32;
  };

  # video: backlight (brightnessctl). input: carried over from the old laptop config
  users.users."eray".extraGroups = [
    "video"
    "input"
  ];

  system.stateVersion = "26.05";

  # Aliases
  environment.shellAliases = {
    rebuild = "sudo git -C /etc/nixos add -A && sudo nixos-rebuild switch --flake /etc/nixos#laptop";
  };
}

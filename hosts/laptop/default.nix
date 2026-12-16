# The laptop. Everything that is the same on both machines is in ../common.nix,
# shared switches (window manager, VPN) are in ../../modules.
#
# To update the whole system (after changing anything in the repo) just run: rebuild
# (alias below) = git add + nixos-rebuild switch --flake /etc/nixos#laptop
{ config, pkgs, inputs, ... }:

{
  imports = [
    ../common.nix
    ../../modules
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

  # Window manager: "qtile", "mango" or "sway" (see modules/wm/default.nix)
  my.wm = "mango";

  # Look (see home/rice/): leave commented = the WM's default (sway: gold).
  my.rice = "nordic";

  # Text sizes (see modules/wm/default.nix).
  my.ui.fontSize = {
    terminal = 14; # kitty, pt
    launcher = 14; # tofi, pt
    bar = 20; # waybar, px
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
    vim = "nvim";
  };

  # Gnome-keyring as secret service
  services.gnome.gnome-keyring.enable = true;
  security.pam.services.ly.enableGnomeKeyring = true; # unlock the keyring at login
}

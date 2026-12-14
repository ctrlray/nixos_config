# Window manager switch.
#
# Pick ONE window manager per machine, in hosts/<host>/default.nix:   my.wm = "mango";
# Every WM has its own system file here (modules/wm/<name>.nix) and its own
# Home Manager file (home/wm/<name>.nix). Each file only switches itself on
# when my.wm matches its name, so all the other WMs stay dormant in the repo.
#
# Adding a new WM (e.g. hyprland):
#   1. add "hyprland" to the enum below
#   2. create modules/wm/hyprland.nix and home/wm/hyprland.nix (copy mango's)
#   3. add one import line to this file and one to home/wm/default.nix
#
# Machines: desktop = mango (or qtile), laptop = sway. The bar (waybar) is NOT part of
# the WM files: it differs per machine and lives in hosts/<host>/home/waybar.nix.
{ lib, ... }:
{
  imports = [
    ./qtile.nix
    ./mango.nix
    ./sway.nix
  ];

  options.my.wm = lib.mkOption {
    type = lib.types.enum [
      "qtile"
      "mango"
      "sway"
    ];
    description = "Which window manager is active. One at a time.";
  };

  # Look (colours of every program): null = the WM's own default.
  # Available rices = files in home/rice/palettes/ (see home/rice/default.nix)
  options.my.rice = lib.mkOption {
    type = lib.types.nullOr lib.types.str;
    default = null;
    description = "Rice (colour scheme) to use with the active WM. null = the WM's default.";
  };
}

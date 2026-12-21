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
# The choice is shared: hosts/common/default.nix sets my.wm (and my.rice, my.cursor) for BOTH machines,
# a host can override it. The bar (waybar) is NOT part of the WM files either: it is one
# shared bar in home/bar/default.nix, the same on every machine.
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

  # Text sizes of the machine. Set per machine in hosts/<host>/default.nix, read by the shared
  # Home Manager files (kitty: home/wm/kitty.nix, launchers: home/wm/*.nix, bar: home/bar + home/rice/theme.nix).
  # Defaults = the desktop values, so a machine that sets nothing looks like the desktop.
  options.my.ui.fontSize = {
    terminal = lib.mkOption {
      type = lib.types.numbers.positive;
      default = 18;
      description = "Kitty font size in pt (fractions like 13.5 work).";
    };
    launcher = lib.mkOption {
      type = lib.types.ints.positive;
      default = 16;
      description = "Launcher font size in pt: fuzzel (mango), rofi (qtile), tofi (sway).";
    };
    bar = lib.mkOption {
      type = lib.types.ints.positive;
      default = 20;
      description = "Waybar font size in px. Height, icons and spacing of the bar scale with it.";
    };
  };

  options.my.ui.cursorSize = lib.mkOption {
    type = lib.types.ints.positive;
    default = 48;
    description = "Default pointer cursor size, for cursors not listed in my.ui.cursorSizes.";
  };

  # The same number can look very different from theme to theme, so a cursor can have its own.
  options.my.ui.cursorSizes = lib.mkOption {
    type = lib.types.attrsOf lib.types.ints.positive;
    default = { };
    example = {
      adwaita = 38;
      capitaine = 48;
    };
    description = "Size per cursor (names as in my.cursor). Cursors not listed use my.ui.cursorSize.";
  };

  # Pointer cursor theme. Available cursors = the `choices` list in home/apps/cursor.nix
  # (checked there, so a typo gives an error that lists them).
  options.my.cursor = lib.mkOption {
    type = lib.types.str;
    default = "pixel";
    description = "Cursor theme: \"pixel\" (own pixel cursor, follows the rice), \"posy\", \"catppuccin-mocha\", ... see home/apps/cursor.nix.";
  };

  # Look (colours of every program): null = the WM's own default.
  # Available rices = files in home/rice/palettes/ (see home/rice/default.nix)
  options.my.rice = lib.mkOption {
    type = lib.types.nullOr lib.types.str;
    default = null;
    description = "Rice (colour scheme) to use with the active WM. null = the WM's default.";
  };
}

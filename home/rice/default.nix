# Rices: the *look* of everything (kitty, waybar, rofi, fuzzel, neovim, zathura,
# window borders, ...). A rice is just a colour palette in home/rice/palettes/<name>.nix;
# home/rice/theme.nix applies the active palette to every program.
#
# Which rice is used:
#   - every WM has a default (home/wm/<wm>.nix: my.rice.name = lib.mkDefault "...")
#   - to use another one with any WM, set in hosts/<host>/default.nix:   my.rice = "nordic";
#     (leave it out / null = the WM's default)
#
# Adding a rice:
#   1. copy home/rice/palettes/nordic.nix to palettes/<name>.nix and recolour it
#      (it shows up automatically, nothing to register)
#   2. copy dotfiles/nvim-themes/gentoo to dotfiles/nvim-themes/<name> and change the `syn`
#      table at the top of its colorscheme.lua (neovim syntax colours are the one thing
#      that is per rice, not generated; surfaces still come from the palette). Give every
#      role its own colour: don't just reuse another rice's file, the terminal colours of
#      a palette are too few and too close to tell keywords, functions and types apart.
#   3. optional: wallpaper at ~/Pictures/wallpaper-<name>.png (see home/wm/wallpaper.nix),
#      or put it in the repo as dotfiles/wallpapers/<name>.jpg and it is linked there for you
#
# Palette keys (all #rrggbb): base bg surface overlay deep dim text accent accent2
# onAccent alert, the 16 terminal colours (black..white, brightBlack..brightWhite) and
# the optional launcherText, capsBg, capsText (Caps Lock badge in waybar; they default
# to alert and bg, so a rice only sets them to look different from its alert colour),
# warning, critical (bar states like battery low; default to alert and red).
#
# Rices: nordic (mango), ultraviolet (qtile), gold (sway), moss, rose, rumda, cherry, nixos, gentoo,
# lagoon, hazard.
# Any rice works with any WM; all but the three WM defaults are picked with my.rice.
{
  config,
  osConfig,
  lib,
  ...
}:
let
  dir = ./palettes;
  files = lib.filterAttrs (f: t: t == "regular" && lib.hasSuffix ".nix" f) (builtins.readDir dir);
  palettes = lib.mapAttrs' (
    f: _: lib.nameValuePair (lib.removeSuffix ".nix" f) (import (dir + "/${f}"))
  ) files;
in
{
  imports = [
    ./theme.nix
    ./neovim.nix
    ./fastfetch.nix
  ];

  options.my.rice = {
    name = lib.mkOption {
      type = lib.types.enum (lib.attrNames palettes);
      description = "Active rice. Defaults come from the WM files; override with my.rice in hosts/<host>/default.nix.";
    };

    palette = lib.mkOption {
      type = lib.types.attrsOf lib.types.str;
      description = "Colours of the active rice as #rrggbb. Read by theme.nix and by the WM files (borders etc.).";
    };
  };

  config = {
    # normal priority beats the WM's mkDefault
    my.rice.name = lib.mkIf (osConfig.my.rice != null) osConfig.my.rice;
    my.rice.palette = palettes.${config.my.rice.name};
  };
}

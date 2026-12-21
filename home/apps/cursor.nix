# Pointer cursor (both machines), picked with my.cursor (like my.wm / my.rice):
#
#   my.cursor = "pixel";              # default: pixel-cursor, recoloured to the rice
#   my.cursor = "posy";               # Posy's Improved Cursor
#   my.cursor = "catppuccin-mocha";   # Catppuccin (mauve accent)
#
# Set it once for both machines in hosts/common/default.nix, or per machine in
# hosts/<host>/default.nix.
#
# Size (per machine): my.ui.cursorSizes.<cursor> if set, otherwise my.ui.cursorSize.
#
# "pixel" is https://github.com/ctrlray/pixel-cursor, recoloured to match the active rice
# (my.rice.name, see home/rice/). A rice gets its pixel cursor automatically. To hand-tune
# one, add an entry to `pixelPalettes` below; rices without an entry use their own palette
# colours (see `fromRice`). All the other cursors have fixed colours and ignore the rice.
#
# Adding a cursor: put one line in `choices` below: its name, the theme name (the folder in
# <package>/share/icons/, check with `ls $(nix build nixpkgs#<pkg> --print-out-paths --no-link)/share/icons`)
# and the package. It shows up in my.cursor automatically.
{
  config,
  osConfig,
  lib,
  pkgs,
  inputs,
  ...
}:
let
  p = config.my.rice.palette;
  rice = config.my.rice.name;
  choice = osConfig.my.cursor;
  sizes = osConfig.my.ui.cursorSizes;

  # names in cursorSizes that are not cursors (typos would otherwise be silently ignored)
  unknownSizes = lib.filter (n: !(choices ? ${n})) (lib.attrNames sizes);

  # ---- "pixel": your own cursor, recoloured per rice ----

  # slots: edge (outer outline), inside (fill), light / main / shade / deep (outline tones)
  # required: edge, inside, main. light / shade / deep are derived from main if left out.
  fromRice = {
    edge = p.base;
    inside = p.text;
    light = p.accent;
    main = p.accent;
    deep = p.deep;
  };

  pixelPalettes = {
    ultraviolet = {
      edge = "#080510";
      inside = "#f1e4ff";
      light = "#c47bff";
      main = "#c47bff";
      shade = "#9854de";
      deep = "#58378a";
    };
    nordic = {
      edge = "#141923";
      inside = "#d3deef";
      light = p.accent;
      main = p.accent;
      shade = "#6089bd";
      deep = p.deep;
    };
  };

  pixelName = "pixel-neon-${rice}";

  # ---- all choices: { name = theme name (folder in share/icons); package = ...; } ----
  # Entries are lazy: only the chosen one is built (the pixel cursor is not built for "posy").
  choices = {
    pixel = {
      name = pixelName; # must match the name given to mkCursor
      package = inputs.pixel-cursor.lib.mkCursor pkgs {
        name = pixelName;
        palette = pixelPalettes.${rice} or fromRice;
      };
    };

    posy = {
      name = "Posy_Cursor";
      package = pkgs.posy-cursors;
    };
    posy-black = {
      name = "Posy_Cursor_Black";
      package = pkgs.posy-cursors;
    };
    posy-mono = {
      name = "Posy_Cursor_Mono";
      package = pkgs.posy-cursors;
    };

    # catppuccin-cursors has flavor + accent: pkgs.catppuccin-cursors.<flavor><Accent>,
    # theme name catppuccin-<flavor>-<accent>-cursors.
    catppuccin-mocha = {
      name = "catppuccin-mocha-mauve-cursors";
      package = pkgs.catppuccin-cursors.mochaMauve;
    };
    catppuccin-macchiato = {
      name = "catppuccin-macchiato-mauve-cursors";
      package = pkgs.catppuccin-cursors.macchiatoMauve;
    };
    catppuccin-frappe = {
      name = "catppuccin-frappe-mauve-cursors";
      package = pkgs.catppuccin-cursors.frappeMauve;
    };
    catppuccin-latte = {
      name = "catppuccin-latte-mauve-cursors";
      package = pkgs.catppuccin-cursors.latteMauve;
    };

    bibata = {
      name = "Bibata-Modern-Classic";
      package = pkgs.bibata-cursors;
    };
    bibata-ice = {
      name = "Bibata-Modern-Ice";
      package = pkgs.bibata-cursors;
    };
    capitaine = {
      name = "capitaine-cursors";
      package = pkgs.capitaine-cursors;
    };
    capitaine-white = {
      name = "capitaine-cursors-white";
      package = pkgs.capitaine-cursors;
    };
    vanilla-dmz = {
      name = "Vanilla-DMZ";
      package = pkgs.vanilla-dmz;
    };
    adwaita = {
      name = "Adwaita";
      package = pkgs.adwaita-icon-theme;
    };
  };

  selected =
    choices.${choice}
      or (throw "my.cursor = \"${choice}\" is not a cursor. Available: ${lib.concatStringsSep ", " (lib.attrNames choices)} (home/apps/cursor.nix)");
in
{
  assertions = [
    {
      assertion = unknownSizes == [ ];
      message = "my.ui.cursorSizes has unknown cursors: ${lib.concatStringsSep ", " unknownSizes}. Available: ${lib.concatStringsSep ", " (lib.attrNames choices)}";
    }
  ];

  home.pointerCursor = {
    enable = true;
    inherit (selected) name package;
    size = sizes.${choice} or osConfig.my.ui.cursorSize; # per machine: hosts/<host>/default.nix
    x11.enable = true;
    gtk.enable = true;
  };
}

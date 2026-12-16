# Pointer cursor (both machines): pixel-cursor (https://github.com/ctrlray/pixel-cursor), recoloured
# to match the active rice (my.rice.name, see home/rice/).
#
# A rice gets its cursor automatically. To hand-tune one, add an entry to `palettes`
# below; rices without an entry use their own palette colours (see `fromRice`).
{
  config,
  osConfig,
  pkgs,
  inputs,
  ...
}:
let
  p = config.my.rice.palette;
  rice = config.my.rice.name;

  # slots: edge (outer outline), inside (fill), light / main / shade / deep (outline tones)
  # required: edge, inside, main. light / shade / deep are derived from main if left out.
  fromRice = {
    edge = p.base;
    inside = p.text;
    light = p.accent;
    main = p.accent;
    deep = p.deep;
  };

  palettes = {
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

  cursorName = "pixel-neon-${rice}";
  cursorPkg = inputs.pixel-cursor.lib.mkCursor pkgs {
    name = cursorName;
    palette = palettes.${rice} or fromRice;
  };
in
{
  home.pointerCursor = {
    enable = true;
    name = cursorName; # must match the name given to mkCursor
    package = cursorPkg;
    size = osConfig.my.ui.cursorSize; # per machine: hosts/<host>/default.nix
    x11.enable = true;
    gtk.enable = true;
  };
}

# Fastfetch, shared by every machine. The logo and the key colours come from the active
# rice (my.rice.palette), so switching rice recolours fastfetch too.
#
# The NixOS logo is two-toned like the original: its six colour slots alternate between
# two colours (1,3,5 and 2,4,6). Colour one is the rice's accent, colour two is the same
# accent darkened towards the background, so the two tones stay visible in every rice
# (accent and accent2 are too close in gold). To use accent2 instead, set `second = p.accent2;`.
#
# Modules that do not apply (battery on the desktop) are hidden by fastfetch itself.
{ config, lib, ... }:
let
  p = config.my.rice.palette;

  # "#rrggbb" -> [ r g b ]
  channels = c: map (i: lib.fromHexString (builtins.substring i 2 c)) [ 1 3 5 ];
  # [ r g b ] -> fastfetch / ANSI truecolor sequence
  ansi = rgb: "38;2;${lib.concatMapStringsSep ";" toString rgb}";
  # mix colour a towards colour b by pct percent
  mix = a: b: pct: lib.zipListsWith (x: y: (x * (100 - pct) + y * pct) / 100) (channels a) (channels b);

  first = ansi (channels p.accent);
  second = ansi (mix p.accent p.base 40);
  title = ansi (channels p.accent2);
  muted = ansi (channels p.dim);
in
{
  xdg.configFile."fastfetch/config.jsonc".text = builtins.toJSON {
    "$schema" = "https://github.com/fastfetch-cli/fastfetch/raw/master/doc/json_schema.json";

    logo = {
      type = "builtin";
      source = "nixos";
      color = {
        "1" = first;
        "2" = second;
        "3" = first;
        "4" = second;
        "5" = first;
        "6" = second;
      };
      padding = {
        top = 1;
        right = 3;
      };
    };

    display = {
      separator = "  ";
      key.width = 6;
      color = {
        keys = first;
        inherit title;
        separator = muted;
      };
    };

    # Names only: no versions, no kernel, no fonts, no resolutions.
    modules = [
      "title"
      "separator"
      {
        type = "os";
        key = "os";
        format = "{name}";
      }
      {
        type = "wm";
        key = "wm";
        format = "{pretty-name}";
      }
      {
        type = "shell";
        key = "shell";
        format = "{pretty-name}";
      }
      {
        type = "terminal";
        key = "term";
        format = "{pretty-name}";
      }
      {
        type = "cpu";
        key = "cpu";
        format = "{name}";
      }
      {
        type = "gpu";
        key = "gpu";
        format = "{name}";
      }
      {
        type = "memory";
        key = "ram";
        format = "{used} / {total}";
      }
      {
        type = "disk";
        key = "disk";
        folders = "/";
        format = "{size-used} / {size-total}";
      }
      {
        type = "battery";
        key = "bat";
        format = "{capacity}";
      }
      {
        type = "uptime";
        key = "up";
        format = "{days}d {hours}h {minutes}m";
      }
      "break"
      {
        type = "colors";
        symbol = "circle";
        paddingLeft = 0;
      }
    ];
  };
}

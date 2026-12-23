# Hazard: neutral black, acid yellow-green accent, signal orange for alerts.
# High contrast, no tinted greys.
{
  # surfaces
  base = "#0c0c0c"; # terminal / editor / launcher background
  bg = "#000000"; # bars, tooltips
  surface = "#1a1a1a"; # blocks, inactive borders
  overlay = "#2b2b2b"; # selections, raised surfaces
  deep = "#5a6600"; # separators, hover

  # text + accents
  dim = "#7c7c7c";
  text = "#ececec";
  accent = "#d7f000";
  accent2 = "#efff6b";
  onAccent = "#0c0c0c"; # text on top of `accent`
  alert = "#ff6a00";

  # terminal colours
  black = "#1a1a1a";
  red = "#ff3b30";
  green = "#7ee000";
  yellow = "#ffc400";
  blue = "#3d9bff";
  magenta = "#ff4fa3";
  cyan = "#00d9c0";
  white = "#c8c8c8";
  brightBlack = "#7c7c7c";
  brightRed = "#ff6f66";
  brightGreen = "#a6ff33";
  brightYellow = "#ffd84d";
  brightBlue = "#75b8ff";
  brightMagenta = "#ff85c0";
  brightCyan = "#4dffe8";
  brightWhite = "#ffffff";

  # optional: bar states
  warning = "#ffc400"; # battery <= 20%
  critical = "#ff3b30"; # battery <= 10%, cpu / memory critical
  capsBg = "#ff6a00";
  capsText = "#000000";
}

# Rose: dusky plum-grey, one rose-pink accent, soft honey for alerts.
# Terminal colours revolve around the rose: raspberry, orchid, apricot, pistachio,
# with dusty sky and seafoam as the only cool counterpoints.
{
  # surfaces
  base = "#211c24"; # terminal / editor / launcher background
  bg = "#1a161d"; # bars, tooltips
  surface = "#2b2530"; # blocks, inactive borders
  overlay = "#38303d"; # selections, raised surfaces
  deep = "#7a4a63"; # separators, hover

  # text + accents
  dim = "#8a7a8f";
  text = "#f2d7e2"; # blush: visibly pink-tinted terminal text
  accent = "#e58fb0"; # rose
  accent2 = "#f2b8cd"; # pale rose
  onAccent = "#211c24"; # text on top of `accent`
  alert = "#f0c27b";

  # terminal colours (rose-centred, each hue clearly apart from its neighbours)
  black = "#2b2530";
  red = "#e8657f"; # raspberry
  green = "#b9c58a"; # pistachio
  yellow = "#f2b880"; # apricot
  blue = "#84b0d4"; # dusty sky
  magenta = "#dd7aa6"; # orchid pink
  cyan = "#7fc7bd"; # seafoam
  white = "#dccbd3";
  brightBlack = "#8a7a8f";
  brightRed = "#f28ca0";
  brightGreen = "#d0dba8";
  brightYellow = "#f8d0a6";
  brightBlue = "#a8c9e4";
  brightMagenta = "#eba0c0";
  brightCyan = "#a6dbd3";
  brightWhite = "#faeef3";

  # optional: bar states
  warning = "#f0c27b"; # battery <= 20%
  critical = "#e06c85"; # battery <= 10%, cpu / memory critical
}

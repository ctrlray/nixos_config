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
  # (hue-shifted toward the rice colour; red/green/yellow stay recognisable)
  black = "#2b2530";
  red = "#e8657f"; # raspberry
  green = "#c5b28a"; # pistachio
  yellow = "#f29680"; # apricot
  blue = "#848fd4"; # dusty sky
  magenta = "#dd7aa4"; # orchid pink
  cyan = "#7fabc7"; # seafoam
  white = "#dccbd3";
  brightBlack = "#8a7a8f";
  brightRed = "#f28ca0";
  brightGreen = "#dbcba8";
  brightYellow = "#f8b7a6";
  brightBlue = "#a8b0e4";
  brightMagenta = "#eba0c0";
  brightCyan = "#a6c7db";
  brightWhite = "#faeef3";

  # optional: bar states
  warning = "#f0c27b"; # battery <= 20%
  critical = "#e06c85"; # battery <= 10%, cpu / memory critical
}

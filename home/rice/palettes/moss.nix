# Moss: deep forest green-black, soft sage accent, warm amber for alerts.
{
  # surfaces
  base = "#1b211c"; # terminal / editor / launcher background
  bg = "#161b17"; # bars, tooltips
  surface = "#252d27"; # blocks, inactive borders
  overlay = "#313b33"; # selections, raised surfaces
  deep = "#4d6b53"; # separators, hover

  # text + accents
  dim = "#77877a";
  text = "#d7e0d2";
  accent = "#8fbf7f"; # sage green
  accent2 = "#b5d6a7"; # pale sage
  onAccent = "#1b211c"; # text on top of `accent`
  alert = "#e8b45a";

  # terminal colours (muted, earthy, same family)
  # (hue-shifted toward the rice colour; red/green/yellow stay recognisable)
  black = "#252d27";
  red = "#d99c7a";
  green = "#8dbf7f";
  yellow = "#e8df5a";
  blue = "#7fb0b8";
  magenta = "#a19bc4";
  cyan = "#7fc4aa";
  white = "#c3cfbd";
  brightBlack = "#77877a";
  brightRed = "#e8b89d";
  brightGreen = "#b2d6a7";
  brightYellow = "#f0eb85";
  brightBlue = "#a3cbd2";
  brightMagenta = "#bcb7d8";
  brightCyan = "#a3dbc6";
  brightWhite = "#eef4ea";

  # optional: bar states (alert is amber already, so only critical differs)
  warning = "#e8b45a"; # battery <= 20%
  critical = "#d9807a"; # battery <= 10%, cpu / memory critical
}

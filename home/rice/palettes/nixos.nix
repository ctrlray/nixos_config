# NixOS: the two logo blues (light sky #7ebae4, deeper #5277c3) on deep navy,
# soft amber for alerts.
{
  # surfaces
  base = "#151c2e"; # terminal / editor / launcher background
  bg = "#0f1524"; # bars, tooltips
  surface = "#1f2940"; # blocks, inactive borders
  overlay = "#2b3856"; # selections, raised surfaces
  deep = "#5277c3"; # separators, hover (the darker logo blue)

  # text + accents
  dim = "#7083a8";
  text = "#e3ecf7";
  accent = "#7ebae4"; # the lighter logo blue
  accent2 = "#a9d3f0";
  onAccent = "#0f1524"; # text on top of `accent`
  alert = "#f0c674";

  # terminal colours (muted, blue-centred)
  # (hue-shifted toward the rice colour; red/green/yellow stay recognisable)
  black = "#1f2940";
  red = "#e070a0";
  green = "#8ccfc3";
  yellow = "#f0eb74";
  blue = "#6f95e0";
  magenta = "#ab9ae0";
  cyan = "#7ebce4";
  white = "#c2cde0";
  brightBlack = "#7083a8";
  brightRed = "#eb98bb";
  brightGreen = "#aee0d7";
  brightYellow = "#f6f3a0";
  brightBlue = "#98b5ee";
  brightMagenta = "#c6bcf0";
  brightCyan = "#a9d4f0";
  brightWhite = "#f2f7fc";
}

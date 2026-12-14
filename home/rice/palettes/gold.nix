# Gold: warm brown earth tones, one gold accent. The look of the laptop's old sway setup
# (kitty theme "Base2Tone Earth Dark" + the hand-made waybar / tofi / sway colours).
{
  # surfaces
  base = "#322d29"; # terminal / editor / launcher background
  bg = "#292521"; # bars, tooltips
  surface = "#3f3a37"; # blocks, inactive borders
  overlay = "#4b4540"; # selections, raised surfaces (between surface and deep)
  deep = "#5b534d"; # separators, hover

  # text + accents
  dim = "#88806d";
  text = "#b5a9a1";
  accent = "#d9b154"; # gold
  accent2 = "#d6b37a"; # soft gold
  onAccent = "#322d29"; # text on top of `accent`
  alert = "#fcc440"; # urgent windows / workspaces

  # terminal colours: exactly Base2Tone Earth Dark (duotone, so some slots repeat)
  black = "#322d29";
  red = "#816d5f";
  green = "#d9b154";
  yellow = "#fcc440";
  blue = "#88786d";
  magenta = "#d9b154";
  cyan = "#967e6e";
  white = "#b5a9a1";
  brightBlack = "#6a5f58";
  brightRed = "#e6b84d";
  brightGreen = "#3f3a37";
  brightYellow = "#5b534d";
  brightBlue = "#796b63";
  brightMagenta = "#dfb99f";
  brightCyan = "#cda956";
  brightWhite = "#fff3eb";

  # optional: bar states and Caps Lock badge (old laptop bar: orange / red)
  warning = "#d08a4e"; # battery <= 20%
  critical = "#c9584a"; # battery <= 10%, cpu / memory critical
  capsBg = "#c9584a";
  capsText = "#fff3eb";
}

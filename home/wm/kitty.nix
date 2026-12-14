# Kitty font, shared by every window manager. The size is per machine: my.ui.fontSize.terminal
# in hosts/<host>/default.nix. Kitty itself is enabled in the WM files (home/wm/<wm>.nix),
# colours come from the rice (home/rice/theme.nix).
{
  osConfig,
  pkgs,
  ...
}:
{
  programs.kitty = {
    font = {
      name = "JetBrainsMono Nerd Font";
      package = pkgs.nerd-fonts.jetbrains-mono;
      size = osConfig.my.ui.fontSize.terminal;
    };
    settings.bold_font = "auto";
  };
}

{
  osConfig,
  lib,
  pkgs,
  ...
}:
let
  active = osConfig.my.wm == "qtile";
in
{
  config = lib.mkIf active {
    # your qtile dotfiles
    xdg.configFile."qtile".source = ../../dotfiles/qtile; # adjust to wherever yours live

    # rofi only exists under qtile
    programs.rofi.enable = true;
    # (move the contents of rofi.nix here, or see note below)

    # qtile-specific kitty bits
    programs.kitty.settings = {
      background_opacity = "0.9";
    };
  };
}

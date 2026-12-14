# Pointer cursor of the laptop (Posy). The desktop has its own in hosts/desktop/home/mouse-cursors.
# home/wm/sway.nix reads this and puts it into the sway config.
{ pkgs, ... }:

{
  home.pointerCursor = {
    enable = true;
    name = "Posy_Cursor";
    package = pkgs.posy-cursors;
    size = 32;
  };
}

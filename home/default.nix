# Home Manager config SHARED by both machines. Each host's home (hosts/<host>/home/default.nix)
# imports this and adds only what is specific to that machine.
#
#   rice/   colour schemes (my.rice)
#   wm/     window managers (my.wm), kitty, wallpaper
#   bar/    waybar (same bar everywhere; the host only adds battery etc.)
#   apps/   user programs
{ ... }:

{
  imports = [
    ./rice
    ./wm
    ./bar
    ./apps
  ];

  programs.git.enable = true;
}

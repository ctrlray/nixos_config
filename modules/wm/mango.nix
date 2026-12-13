# Mango (Wayland compositor). Active only when my.wm = "mango".
# programs.mango comes with nixpkgs: it installs mango, sets up the portals
# and adds a "mango" entry to the display manager (ly).
# User-level stuff (config file, launcher, ...) lives in home/wm/mango.nix.
{
  config,
  lib,
  pkgs,
  ...
}:
{
  config = lib.mkIf (config.my.wm == "mango") {
    programs.mango.enable = true;

    # Screen sharing
    xdg.portal.wlr.settings.screencast = {
      chooser_type = "dmenu";
      chooser_cmd = "${pkgs.fuzzel}/bin/fuzzel --dmenu";
    };
  };

}

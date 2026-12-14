# Sway (Wayland compositor). Active only when my.wm = "sway".
# programs.sway comes with nixpkgs: it installs sway, sets up the portals and adds a
# "sway" entry to the display manager (ly). It also writes /etc/sway/config.d/nixos.conf
# (session/dbus environment), which home/wm/sway/config includes.
# User-level stuff (config file, launcher, terminal) lives in home/wm/sway.nix.
{
  config,
  lib,
  pkgs,
  ...
}:
{
  config = lib.mkIf (config.my.wm == "sway") {
    programs.sway = {
      enable = true;
      wrapperFeatures.gtk = true;
      # What the sway session itself needs (the bar and launcher come from Home Manager).
      # Programs that only this machine wants (brightnessctl, flameshot, ...) are in hosts/laptop/.
      extraPackages = with pkgs; [
        swayidle
        swaylock
        autotiling # for easier tiling
        wl-clipboard # clipboard tool (not manager) for wayland
        mako # notifications
        swaybg
        grim
      ];
    };
    xdg.portal.wlr.settings.screencast = {
      chooser_type = "dmenu";
      chooser_cmd = "${pkgs.tofi}/bin/tofi";
    };
  };
}

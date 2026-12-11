# Wallpaper per rice, for the WMs listed in `wallpaperWms` below.
#
# Put the wallpaper of a rice in  ~/Pictures/wallpaper-<rice>.png  (or .jpg / .jpeg),
# e.g. wallpaper-nordic.png, wallpaper-ultraviolet.jpg. Switch rice, get its wallpaper.
# `set-wallpaper` applies it (swaybg on Wayland, feh on X11); run it again after
# replacing the file (mango: SUPER+w). Without a file: plain bg colour on Wayland,
# nothing on X11.
#
# Like waybar, it is only installed here; each WM starts it itself:
#   mango -> `exec_once=set-wallpaper` in home/wm/mango/config.conf
#   qtile -> `set-wallpaper` in autostart() in dotfiles/qtile/config.py
{
  osConfig,
  config,
  lib,
  pkgs,
  ...
}:
let
  wallpaperWms = [
    "mango"
    "qtile"
  ];

  rice = config.my.rice.name;

  # fallback colour (rrggbb) when there is no wallpaper file (Wayland)
  bg = lib.removePrefix "#" config.my.rice.palette.bg;

  setWallpaper = pkgs.writeShellScriptBin "set-wallpaper" ''
    dir="$HOME/Pictures"
    state="''${XDG_RUNTIME_DIR:-/tmp}/set-wallpaper.pid"

    img=""
    for ext in png jpg jpeg; do
      if [ -f "$dir/wallpaper-${rice}.$ext" ]; then
        img="$dir/wallpaper-${rice}.$ext"
        break
      fi
    done
    [ -n "$img" ] || echo "set-wallpaper: no $dir/wallpaper-${rice}.(png|jpg|jpeg)" >&2

    if [ -n "$WAYLAND_DISPLAY" ]; then
      old=$(cat "$state" 2>/dev/null)

      # start the new one first, then stop the old one: no flicker on reload
      if [ -n "$img" ]; then
        ${pkgs.swaybg}/bin/swaybg -i "$img" -m fill -c ${bg} >/dev/null 2>&1 &
      else
        ${pkgs.swaybg}/bin/swaybg -c ${bg} >/dev/null 2>&1 &
      fi
      echo $! > "$state"
      disown

      sleep 0.3
      [ -n "$old" ] && kill "$old" 2>/dev/null
    elif [ -n "$img" ]; then
      ${pkgs.feh}/bin/feh --bg-fill "$img"
    fi
    exit 0
  '';
in
{
  config = lib.mkIf (builtins.elem osConfig.my.wm wallpaperWms) {
    home.packages = [ setWallpaper ];
  };
}

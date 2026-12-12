# Wallpaper per rice, for the WMs listed in `wallpaperWms` below.
#
# Put the wallpaper of a rice in  ~/Pictures/wallpaper-<rice>.png  (or .jpg / .jpeg),
# e.g. wallpaper-nordic.png, wallpaper-ultraviolet.jpg. Switch rice, get its wallpaper.
# `set-wallpaper` applies it (swaybg on Wayland, feh on X11). It also runs by itself
# after every rebuild/switch while you are logged in, so changing my.rice swaps the
# wallpaper right away. Run it by hand only after replacing the file (mango: SUPER+w).
# Without a file: plain bg colour on Wayland, nothing on X11.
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

    # Apply the wallpaper of the (new) rice right after a rebuild.
    # Home Manager activation runs as a system service, outside your graphical
    # session, so it has to find the session first (Wayland socket or X display)
    # and it must not start swaybg itself: the service would kill it again when
    # it ends. systemd-run --user lets the user manager own the process instead.
    # No graphical session running (e.g. at boot) = nothing happens.
    home.activation.applyWallpaper = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
      rt="''${XDG_RUNTIME_DIR:-/run/user/$(id -u)}"
      envs=(--setenv=XDG_RUNTIME_DIR="$rt" --setenv=PATH=${lib.makeBinPath [ pkgs.coreutils ]})
      session=""
      for s in "$rt"/wayland-[0-9]*; do
        case "$s" in *.lock) continue ;; esac
        if [ -S "$s" ]; then
          envs+=(--setenv=WAYLAND_DISPLAY="''${s##*/}")
          session=1
          break
        fi
      done
      if [ -z "$session" ] && [ -S /tmp/.X11-unix/X0 ]; then
        envs+=(--setenv=DISPLAY=:0)
        session=1
      fi
      if [ -n "$session" ]; then
        run ${pkgs.systemd}/bin/systemd-run --user --quiet --collect \
          -p KillMode=process "''${envs[@]}" ${setWallpaper}/bin/set-wallpaper || true
      fi
    '';
  };
}

# Wallpaper per rice, for the WMs listed in `wallpaperWms` below.
#
# Put the wallpaper of a rice in  ~/Pictures/wallpaper-<rice>.png  (or .jpg / .jpeg),
# e.g. wallpaper-nordic.png, wallpaper-ultraviolet.jpg. Switch rice, get its wallpaper.
# `set-wallpaper` applies it (swaybg on Wayland, feh on X11). It also runs by itself
# after every rebuild/switch while you are logged in, so changing my.rice swaps the
# wallpaper right away. Run it by hand only after replacing the file (mango: SUPER+w).
# Without a file: plain bg colour on Wayland, nothing on X11.
#
# A rice can also ship its wallpaper inside the repo: dotfiles/wallpapers/<rice>.(png|jpg|jpeg)
# is linked to ~/Pictures/wallpaper-<rice>.<ext> while that rice is active (gold does this).
#
# Like waybar, it is only installed here; each WM starts it itself:
#   mango -> `exec_once=set-wallpaper` in home/wm/mango/config.conf
#   sway  -> `exec set-wallpaper` in home/wm/sway/config
#   qtile -> `set-wallpaper` in autostart() in dotfiles/qtile/config.py
#
# The script only references the tool of its own session type (swaybg on Wayland, feh on
# X11), so a Wayland machine never pulls in feh and the other way round.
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
    "sway"
    "qtile"
  ];

  # qtile is the only X11 WM here, everything else is Wayland
  wayland = osConfig.my.wm != "qtile";

  rice = config.my.rice.name;

  # wallpapers shipped in the repo for the active rice (dotfiles/wallpapers/<rice>.*)
  # shippedDir = ../../dotfiles/wallpapers;
  # shipped = lib.filterAttrs (f: _: lib.hasPrefix "${rice}." f) (builtins.readDir shippedDir);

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

    ${
      if wayland then
        ''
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
        ''
      else
        ''
          [ -n "$img" ] && ${pkgs.feh}/bin/feh --bg-fill "$img"
        ''
    }
    exit 0
  '';
in
{
  config = lib.mkIf (builtins.elem osConfig.my.wm wallpaperWms) {
    home.packages = [ setWallpaper ];

    # Wallpaper that comes with the repo for this rice (if there is one)
    # home.file = lib.mapAttrs' (
    #   f: _: lib.nameValuePair "Pictures/wallpaper-${f}" { source = shippedDir + "/${f}"; }
    # ) shipped;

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

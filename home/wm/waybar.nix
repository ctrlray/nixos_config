# Active only for WMs listed in `workspaceModules` below, so it stays off on qtile
# (qtile has its own bar in dotfiles/qtile/config.py).
#
# The bar is only *installed and configured* here. Each WM starts it itself:
#   mango -> `exec_once=waybar` in home/wm/mango/config.conf
#
# Adding another Wayland WM later (e.g. niri):
#   1. add it to `workspaceModules` below with its Waybar workspace module name
#   2. start `waybar` from that WM's autostart
{
  osConfig,
  lib,
  pkgs,
  ...
}:
let
  wm = osConfig.my.wm;

  # WM name -> Waybar module that shows its workspaces
  workspaceModules = {
    mango = "mango/workspaces";
    # niri = "niri/workspaces";
    # hyprland = "hyprland/workspaces";
  };

  # Colours: same palette as the qtile bar
  c = {
    bg = "#171325";
    surface = "#221b38";
    deep = "#6d28d9";
    purple = "#8b5cf6";
    light = "#c4b5fd";
    fg = "#e6e6ef";
    alert = "#f59e0b";
    dim = "#6f6788";
  };

  # --- Monitor brightness over DDC (port of dotfiles/qtile/ddc_brightness.py) ---
  # The value is cached in $XDG_RUNTIME_DIR, because ddcutil is slow (~1s).
  # Like the qtile widget, it only re-reads the monitor after a re-login.
  brightness = pkgs.writeShellScript "ddc-brightness" ''
    bus=12      # same i2c bus as in the qtile config (ddcutil detect)
    step=10     # percent per click / scroll tick
    ddc=${pkgs.ddcutil}/bin/ddcutil
    state="''${XDG_RUNTIME_DIR:-/tmp}/ddc-brightness"

    read_monitor() {
      out=$($ddc -t --bus "$bus" getvcp 10) || return 1
      # terse output looks like: VCP 10 C <current> <max>
      set -- $out
      [ -n "$4" ] && [ -n "$5" ] || return 1
      echo "$4 $5" > "$state"
    }

    [ -f "$state" ] || read_monitor || { echo "󰃟 ?"; exit 0; }

    case "''${1:-show}" in
      up|down)
        exec 9>"$state.lock"
        ${pkgs.util-linux}/bin/flock 9
        read -r cur max < "$state"
        delta=$(( step * max / 100 ))
        [ "$1" = down ] && delta=$(( -delta ))
        new=$(( cur + delta ))
        [ "$new" -lt 0 ] && new=0
        [ "$new" -gt "$max" ] && new=$max
        $ddc -t --bus "$bus" setvcp --noverify 10 "$new"
        echo "$new $max" > "$state"
        ${pkgs.procps}/bin/pkill -RTMIN+8 waybar
        ;;
      *)
        read -r cur max < "$state"
        echo "󰃟 $(( cur * 100 / max ))%"
        ;;
    esac
  '';

  # --- Night light (port of dotfiles/qtile/nightlight.py, Wayland version) ---
  # On Wayland the colour change only lasts while gammastep keeps running, so
  # every change starts a fresh background gammastep and stops the old one.
  nightlight = pkgs.writeShellScript "nightlight" ''
    min=2000; max=6500; step=250; default=3800   # max = night light off
    run="''${XDG_RUNTIME_DIR:-/tmp}/nightlight"   # cleared on logout/reboot
    cache="$HOME/.cache/nightlight"
    mkdir -p "$run" "$cache"
    cur=$(cat "$run/current" 2>/dev/null || echo $max)

    apply() {
      t=$1
      [ "$t" -lt $min ] && t=$min
      [ "$t" -gt $max ] && t=$max
      old=$(cat "$run/pid" 2>/dev/null)
      if [ "$t" -lt $max ]; then
        ${pkgs.gammastep}/bin/gammastep -m wayland -P -O "$t" >/dev/null 2>&1 &
        echo $! > "$run/pid"
        disown
        sleep 0.3   # let the new one take over before stopping the old one
      else
        rm -f "$run/pid"
      fi
      [ -n "$old" ] && kill "$old" 2>/dev/null
      echo "$t" > "$run/current"
      ${pkgs.procps}/bin/pkill -RTMIN+9 waybar
    }

    case "''${1:-status}" in
      toggle)
        if [ "$cur" -ge $max ]; then
          apply "$(cat "$cache/last" 2>/dev/null || echo $default)"
        else
          echo "$cur" > "$cache/last"
          apply $max
        fi
        ;;
      up)   apply $(( cur + step )) ;;
      down) apply $(( cur - step )) ;;
      *)
        if [ "$cur" -ge $max ]; then echo "󰖙 off"; else echo "󰖔 ''${cur}K"; fi
        ;;
    esac
  '';
in
{
  config = lib.mkIf (workspaceModules ? ${wm}) {
    programs.waybar = {
      enable = true;
      # No systemd service: the WM starts waybar (see header comment)
      systemd.enable = false;

      settings.mainBar = {
        layer = "top";
        position = "top";
        height = 38;
        margin-top = 8;
        margin-left = 8;
        margin-right = 8;

        modules-left = [ workspaceModules.${wm} ];
        modules-center = [ "clock" ];
        modules-right = [
          "tray"
          "custom/nightlight"
          "custom/brightness"
          "wireplumber"
        ];

        "${workspaceModules.${wm}}" = {
          format = "{value}";
          on-click = "activate";
        };

        clock = {
          interval = 1;
          format = " {:%A %Y-%m-%d, %H:%M:%S} ";
          # Hover for a calendar, no click needed
          tooltip-format = "<tt>{calendar}</tt>";
          calendar = {
            mode = "month";
            on-scroll = 1;
          };
        };

        tray = {
          icon-size = 22;
          spacing = 10;
        };

        "custom/nightlight" = {
          exec = "${nightlight} status";
          interval = "once";
          signal = 9;
          on-click = "${nightlight} toggle";
          on-scroll-up = "${nightlight} up";
          on-scroll-down = "${nightlight} down";
          tooltip = false;
        };

        "custom/brightness" = {
          exec = "${brightness} show";
          interval = "once";
          signal = 8;
          on-click = "${brightness} up";
          on-click-right = "${brightness} down";
          on-scroll-up = "${brightness} up";
          on-scroll-down = "${brightness} down";
          tooltip = false;
        };

        wireplumber = {
          format = "󰕾 {volume}%";
          format-muted = "󰝟 muted";
          scroll-step = 5;
          on-click = "${pkgs.pavucontrol}/bin/pavucontrol";
          on-click-right = "${pkgs.wireplumber}/bin/wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle";
          tooltip = false;
        };
      };

      style = ''
        * {
          font-family: "JetBrainsMono Nerd Font";
          font-weight: bold;
          font-size: 20px;
          min-height: 0;
          border: none;
          border-radius: 0;
        }

        window#waybar {
          background: ${c.bg};
          color: ${c.fg};
          border-bottom: 2px solid ${c.purple};
        }

        tooltip {
          background: ${c.bg};
          border: 2px solid ${c.purple};
        }
        tooltip label { color: ${c.fg}; }

        #workspaces button {
          padding: 0 10px;
          color: ${c.fg};
          background: transparent;
          box-shadow: none;
          text-shadow: none;
        }
        #workspaces button.empty { color: ${c.dim}; }
        #workspaces button.active { background: ${c.purple}; color: ${c.fg}; }
        #workspaces button.urgent { background: ${c.alert}; color: ${c.bg}; }
        #workspaces button.overview { background: ${c.deep}; color: ${c.fg}; }

        #clock { color: ${c.fg}; }

        #tray,
        #custom-nightlight,
        #custom-brightness,
        #wireplumber {
          padding: 0 14px;
          border-left: 2px solid ${c.deep};
        }
        #custom-nightlight,
        #custom-brightness,
        #wireplumber { color: ${c.light}; }
        #wireplumber.muted { color: ${c.dim}; }
      '';
    };
  };
}

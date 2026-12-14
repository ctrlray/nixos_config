# Waybar of the DESKTOP (ddc monitor brightness, night light slider, ...).
# The laptop has its own bar: hosts/laptop/home/waybar.nix.
#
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
  config,
  osConfig,
  lib,
  pkgs,
  ...
}:
let
  wm = osConfig.my.wm;
  p = config.my.rice.palette;

  # WM name -> Waybar module that shows its workspaces
  workspaceModules = {
    mango = "mango/workspaces";
    sway = "sway/workspaces";
    # niri = "niri/workspaces";
    # hyprland = "hyprland/workspaces";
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
  #
  # The old one must be gone *before* the new one starts: the compositor gives
  # gamma control of an output to one client at a time, and when a second
  # gammastep shows up while the first still holds it, the compositor resets
  # the output instead (= night light switched off on every second change).
  # The price is a very short flash of the normal colours during a change.
  nightlight = pkgs.writeShellScript "nightlight" ''
    min=2000; max=6500; step=250; default=3800   # max = night light off
    run="''${XDG_RUNTIME_DIR:-/tmp}/nightlight"   # cleared on logout/reboot
    cache="$HOME/.cache/nightlight"
    mkdir -p "$run" "$cache"

    read_cur() { cat "$run/current" 2>/dev/null || echo $max; }

    # One change at a time (fast scrolling starts several of these at once).
    # fd 9 is closed for gammastep below, so it does not keep the lock.
    lock()   { exec 9>"$run/lock"; ${pkgs.util-linux}/bin/flock 9; }
    unlock() { exec 9>&-; }

    # Stop the running gammastep (if any) and wait until it has really exited
    stop_old() {
      old=$(cat "$run/pid" 2>/dev/null)
      rm -f "$run/pid"
      [ -n "$old" ] || return 0
      kill "$old" 2>/dev/null || return 0
      n=0
      while kill -0 "$old" 2>/dev/null && [ "$n" -lt 40 ]; do
        sleep 0.025
        n=$(( n + 1 ))
      done
      sleep 0.05   # let the compositor notice that the gamma control is free
    }

    apply() {
      t=$1
      [ "$t" -lt $min ] && t=$min
      [ "$t" -gt $max ] && t=$max
      stop_old
      if [ "$t" -lt $max ]; then
        ${pkgs.gammastep}/bin/gammastep -m wayland -P -O "$t" >/dev/null 2>&1 9>&- &
        echo $! > "$run/pid"
        disown
      fi
      echo "$t" > "$run/current"
      ${pkgs.procps}/bin/pkill -RTMIN+9 waybar
    }

    case "''${1:-status}" in
      toggle)
        lock
        cur=$(read_cur)
        if [ "$cur" -ge $max ]; then
          apply "$(cat "$cache/last" 2>/dev/null || echo $default)"
        else
          echo "$cur" > "$cache/last"
          apply $max
        fi
        ;;
      up)   lock; apply $(( $(read_cur) + step )) ;;
      down) lock; apply $(( $(read_cur) - step )) ;;
      slider)
        # Second right-click closes the slider again
        ${pkgs.procps}/bin/pkill -f "yad.*Night light" && exit 0
        cur=$(read_cur)
        # Apply only the newest value: wait briefly for further slider
        # events, because every apply restarts gammastep
        while read -r line; do
          while read -r -t 0.15 next; do line=$next; done
          lock
          apply "''${line%%.*}"
          unlock
        done < <(${pkgs.yad}/bin/yad --scale --title="Night light" \
          --text="Color temperature (K)" \
          --min-value=$min --max-value=$max --step=100 \
          --value="$cur" --print-partial --fixed --width=350 \
          --button=Close:0)
        ;;
      *)
        cur=$(read_cur)
        if [ "$cur" -ge $max ]; then echo "󰖙 off"; else echo "󰖔 ''${cur}K"; fi
        ;;
    esac
  '';

  # --- Year overview (port of the qtile clock's floating `cal -y` window) ---
  # Floating via `window_rule` for app_id "floatcal" in home/wm/mango/config.conf.
  # Clicking again while it is open closes it. Any key closes it, too.
  yearCalendar = pkgs.writeShellScript "year-calendar" ''
    ${pkgs.procps}/bin/pkill -f "kitty --class floatcal" && exit 0
    exec ${pkgs.kitty}/bin/kitty --class floatcal \
      -o remember_window_size=no \
      -o initial_window_width=68c -o initial_window_height=34c \
      -e bash -c '${pkgs.util-linux}/bin/cal -y; read -n1'
  '';

  # --- Caps Lock warning (port of dotfiles/qtile/capslock_indicator.py) ---
  # Reads the keyboard LED from sysfs (world-readable, no `input` group needed).
  # Runs continuously and prints a line only when the state changes. Empty text
  # = Waybar hides the module, so the bar is unchanged while Caps Lock is off.
  # Look: home/rice/theme.nix (#custom-capslock), colours from the rice.
  capsLock = pkgs.writeShellScript "caps-lock" ''
    sleep=${pkgs.coreutils}/bin/sleep
    last=""
    while true; do
      state=0
      for led in /sys/class/leds/*::capslock/brightness; do
        [ -r "$led" ] || continue
        read -r v < "$led" || continue
        if [ "$v" != 0 ]; then
          state=1
          break
        fi
      done
      if [ "$state" != "$last" ]; then
        last=$state
        if [ "$state" = 1 ]; then
          echo '{"text": " CAPS LOCK", "class": "on"}'
        else
          echo '{"text": "", "class": "off"}'
        fi
      fi
      $sleep 0.2
    done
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
          "custom/capslock"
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
          # Left click: floating year overview (like qtile)
          on-click = "${yearCalendar}";
          # Hover: month calendar, today highlighted. Scroll while hovering:
          # up = later months, down = back. The tooltip resets to the current
          # month once you leave the clock.
          tooltip-format = "<tt>{calendar}</tt>";
          calendar = {
            mode = "month";
            on-scroll = 1; # months per scroll step
            format.today = "<span color='${p.accent}'><b><u>{}</u></b></span>";
          };
          actions = {
            on-scroll-up = "shift_up";
            on-scroll-down = "shift_down";
          };
        };

        tray = {
          icon-size = 22;
          spacing = 10;
        };

        "custom/capslock" = {
          exec = "${capsLock}";
          return-type = "json";
          format = "{}";
          tooltip = false;
        };

        "custom/nightlight" = {
          exec = "${nightlight} status";
          interval = "once";
          signal = 9;
          on-click = "${nightlight} toggle";
          on-click-right = "${nightlight} slider";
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

      # Colours/look come from the active rice (home/rice/), not from here
    };
  };
}

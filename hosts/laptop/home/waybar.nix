# Waybar of the laptop (ported from the old dotfiles/waybar/config.jsonc + scripts).
# Active only with sway. Look/colours come from the rice (home/rice/theme.nix); this file
# only says what is on the bar. Sway starts the bar itself (`bar { swaybar_command waybar }`
# in home/wm/sway/config), so there is no systemd service.
#
# The desktop has a different bar (ddc brightness, ...): hosts/desktop/home/waybar.nix.
{
  config,
  osConfig,
  lib,
  pkgs,
  ...
}:
let
  p = config.my.rice.palette;
  wm = osConfig.my.wm;

workspaceModules = {
	mango = "mango/workspaces";
	sway = "sway/workspaces";
};

  # --- Backlight: brightnessctl -> JSON for waybar ---
  brightness = pkgs.writeShellScript "brightness" ''
    value=$(${pkgs.brightnessctl}/bin/brightnessctl -m | ${pkgs.coreutils}/bin/cut -d, -f4 | ${pkgs.coreutils}/bin/tr -d '%')

    [[ -z "$value" ]] && value=0

    echo "{\"percentage\": $value}"
  '';

  # --- Night mode: gammastep on/off ---
  nightToggle = pkgs.writeShellScript "night-toggle" ''
    pid=$(${pkgs.procps}/bin/pgrep -x gammastep)

    if [[ "$1" == "toggle" ]]; then
      if [[ -n "$pid" ]]; then
        kill "$pid"
      else
        ${pkgs.gammastep}/bin/gammastep -O 2600 &
      fi
    fi

    if [[ -n "$pid" ]]; then
      echo '{"text": "◐", "tooltip": "Night mode on"}'
    else
      echo '{"text": "○", "tooltip": "Night mode off"}'
    fi
  '';

  # --- Caps Lock warning ---
  # Reads the keyboard LED from sysfs (world-readable). Runs continuously and prints a
  # line only when the state changes. Empty text = Waybar hides the module.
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
          echo '{"text": " CAPS LOCK", "class": "on"}'
        else
          echo '{"text": "", "class": "off"}'
        fi
      fi
      $sleep 0.2
    done
  '';

  bctl = "${pkgs.brightnessctl}/bin/brightnessctl";
  pkill = "${pkgs.procps}/bin/pkill";
in
{
  config = lib.mkIf ( workspaceModules ? ${wm}) {
    programs.waybar = {
      enable = true;
      # No systemd service: sway starts waybar (see header comment)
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
          "custom/gammastep"
          "custom/brightness"
          "battery"
          "memory"
          "cpu"
          "pulseaudio"
        ];

        "${workspaceModules.${wm}}" = {
          disable-scroll = true;
          all-outputs = true;
          tooltip = false;
        };

        clock = {
          format = "{:%A %F, %H:%M:%S}";
          interval = 1;
          tooltip = true;
          tooltip-format = "<tt><small>{calendar}</small></tt>";
          calendar = {
            mode = "month";
            mode-mon-col = 3;
            weeks-pos = "left";
            iso8601 = true;
            on-scroll = 1;
            on-click-right = "mode";
            format = {
              months = "<span color='${p.accent2}'><b>{}</b></span>";
              weekdays = "<span color='${p.dim}'>{}</span>";
              weeks = "<span color='${p.dim}'>W{}</span>";
              days = "<span color='${p.text}'>{}</span>";
              today = "<span color='${p.accent}'><b>[{}]</b></span>";
            };
          };
          actions = {
            on-click-right = "mode";
            on-scroll-up = "shift_up";
            on-scroll-down = "shift_down";
          };
        };

        "custom/capslock" = {
          exec = "${capsLock}";
          return-type = "json";
          format = "{}";
          tooltip = false;
        };

        tray = {
          spacing = 10;
          tooltip = false;
        };

        "custom/gammastep" = {
          exec = "${nightToggle}";
          interval = 10;
          return-type = "json";
          on-click = "${nightToggle} toggle";
        };

        "custom/brightness" = {
          format = "☼ {percentage}%";
          return-type = "json";
          exec = "${brightness}";
          interval = 5;
          signal = 8;
          on-click = "${bctl} -n set 10%+ && ${pkill} -RTMIN+8 waybar";
          on-click-right = "${bctl} -n set 10%- && ${pkill} -RTMIN+8 waybar";
          on-scroll-up = "${bctl} -n set 5%+ && ${pkill} -RTMIN+8 waybar";
          on-scroll-down = "${bctl} -n set 5%- && ${pkill} -RTMIN+8 waybar";
          tooltip = false;
        };

        battery = {
          format = "bat {capacity}%";
          interval = 5;
          states = {
            warning = 20;
            critical = 10;
          };
          tooltip = false;
        };

        memory = {
          format = "mem {percentage}%";
          interval = 2;
          states.critical = 80;
        };

        cpu = {
          format = "cpu {usage}%";
          interval = 2;
          states.critical = 90;
        };

        pulseaudio = {
          scroll-step = 5;
          max-volume = 100;
          format = "vol {volume}%";
          format-muted = "vol muted";
          format-bluetooth = "vol {volume}%";
          nospacing = 1;
          on-click = "${pkgs.pavucontrol}/bin/pavucontrol";
          on-click-right = "${pkgs.wireplumber}/bin/wpctl set-mute @DEFAULT_SINK@ toggle";
          tooltip = false;
        };
      };

      # Colours/look come from the active rice (home/rice/), not from here
    };
  };
}

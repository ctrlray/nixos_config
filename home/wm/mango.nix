# Home Manager side of Mango. Active only when my.wm = "mango".
{
  config,
  osConfig,
  lib,
  pkgs,
  ...
}:
let
  p = config.my.rice.palette;
  # "#rrggbb" + alpha -> mango's 0xRRGGBBAA
  mc = c: a: "0x${lib.removePrefix "#" c}${a}";
in
{
  # Extra mango lines for one machine (autostart, keys). Set in hosts/<host>/home/,
  # written to ~/.config/mango/host.conf, which config.conf includes.
  options.my.mango.extraConfig = lib.mkOption {
    type = lib.types.lines;
    default = "";
    description = "Machine-specific mango config lines.";
  };

  config = lib.mkIf (osConfig.my.wm == "mango") {
    # Default look for this WM (home/rice/). Override with my.rice in hosts/<host>/default.nix
    my.rice.name = lib.mkDefault "nordic";

    # Window colours from the rice palette, included by config.conf
    xdg.configFile."mango/rice.conf".text = ''
      # Generated from home/rice/ (palette). Edit the rice, not this file.
      root_color=${mc p.bg "ff"}
      border_color=${mc p.surface "ff"}
      focus_color=${mc p.accent "ff"}
      urgent_color=${mc p.alert "ff"}
      maximized_screen_color=${mc p.green "ff"}
      scratchpad_color=${mc p.dim "ff"}
      global_color=${mc p.magenta "ff"}
      overlay_color=${mc p.accent2 "ff"}
      drop_color=${mc p.accent "55"}
      split_color=${mc p.alert "ff"}

      cursor_theme=${config.home.pointerCursor.name}
      cursor_size=${toString config.home.pointerCursor.size}
    '';

    # Machine-specific lines (hosts/<host>/home/), included by config.conf
    xdg.configFile."mango/host.conf".text = ''
      # Generated from my.mango.extraConfig of this machine (hosts/<host>/home/).
      ${config.my.mango.extraConfig}
    '';

    # Mango config (keybinds, appearance, autostart). Edit it in
    # home/wm/mango/config.conf, rebuild, then press SUPER+r to reload.
    xdg.configFile."mango/config.conf".source = ./mango/config.conf;

    programs.fuzzel = {
      enable = true;
      settings = {
        main = {
          font = "JetBrainsMono Nerd Font:size=${toString osConfig.my.ui.fontSize.launcher}";
          terminal = "kitty";
        };
        border = {
          width = 2;
          radius = 6;
        };
      };
    };

    programs.kitty = {
      enable = true;

      # Font (and its size per machine): home/wm/kitty.nix
      settings = {
        window_padding_width = 12;
        background_opacity = 0.92;
        cursor_shape = "beam";
        confirm_os_window_close = 0;
        enable_audio_bell = false;
      };
    };

    home.packages = with pkgs; [
      wl-clipboard # clipboard for neovim etc. (xclip does not work on Wayland)
      swayidle # suspend when idle (replacement for xidlehook), started in config.conf
    ];
  };
}

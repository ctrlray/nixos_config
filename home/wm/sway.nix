# Home Manager side of Sway. Active only when my.wm = "sway".
#
#   home/wm/sway/config               keybinds, appearance, autostart (plain sway config)
#   ~/.config/sway/config.d/10-rice.conf   window colours + cursor, generated below from the rice
#   ~/.config/sway/config.d/50-host.conf   mouse + machine-specific lines (my.sway.extraConfig,
#                                          set in hosts/<host>/home/)
#
# The bar (waybar) is shared: home/bar/default.nix. It is started by the
# `bar { swaybar_command waybar }` block in the sway config.
{
  config,
  osConfig,
  lib,
  pkgs,
  ...
}:
let
  p = config.my.rice.palette;
  cursor = config.home.pointerCursor;
in
{
  options.my.sway.extraConfig = lib.mkOption {
    type = lib.types.lines;
    default = "";
    description = "Machine-specific sway config lines (autostart, keys).";
  };

  config = lib.mkIf (osConfig.my.wm == "sway") {
    # Default look for this WM (home/rice/). Override with my.rice in hosts/<host>/default.nix
    my.rice.name = lib.mkDefault "gold";

    # Sway config. Edit it in home/wm/sway/config, rebuild, then press SUPER+Shift+c to reload.
    xdg.configFile."sway/config".source = ./sway/config;

    # Window colours (and cursor) from the rice, included by the sway config
    xdg.configFile."sway/config.d/10-rice.conf".text = ''
      # Generated from home/rice/ (palette). Edit the rice, not this file.
      # class                  border          background    text              indicator       child_border
      client.focused           ${p.accent}     ${p.base}     ${p.brightWhite}  ${p.accent}     ${p.accent}
      client.focused_inactive  ${p.deep}       ${p.base}     ${p.text}         ${p.deep}       ${p.deep}
      client.unfocused         ${p.surface}    ${p.base}     ${p.text}         ${p.surface}    ${p.surface}
      client.urgent            ${p.alert}      ${p.base}     ${p.alert}        ${p.alert}      ${p.alert}
      ${lib.optionalString (cursor != null) "seat * xcursor_theme ${cursor.name} ${toString cursor.size}"}
    '';

    # Mouse (same on both machines) + the lines of this machine
    xdg.configFile."sway/config.d/50-host.conf".text = ''
      input type:pointer {
          accel_profile "flat"
          pointer_accel 0
      }

      ${config.my.sway.extraConfig}
    '';

    # Launcher (SUPER+d). Its colours come from the rice (home/rice/theme.nix)
    programs.tofi = {
      enable = true;
      settings = {
        # Fonts
        font = "JetBrainsMono Nerd Font SemiBold";
        font-size = osConfig.my.ui.fontSize.launcher;
        hint-font = false;

        # Selection
        selection-background-padding = "2, 8";
        selection-background-corner-radius = 0;

        # Text layout
        prompt-text = " ";
        prompt-padding = 8;
        placeholder-text = "search...";
        num-results = 8;
        result-spacing = 6;
        horizontal = false;

        # Cursor
        text-cursor = true;
        text-cursor-style = "bar";

        # Window (flat 2px border, no radius)
        width = 350;
        height = 300;
        border-width = 2;
        outline-width = 0;
        corner-radius = 0;
        padding-top = 14;
        padding-bottom = 14;
        padding-left = 16;
        padding-right = 16;
        clip-to-padding = true;

        # Positioning
        anchor = "center";
        exclusive-zone = -1;

        # Behaviour
        history = true;
        matching-algorithm = "fuzzy";
        require-match = true;
        drun-launch = true;
      };
    };

    # Terminal (colours come from the rice)
    programs.kitty = {
      enable = true;
      settings.confirm_os_window_close = 0;
    };
  };
}

# Home Manager side of Qtile. Active only when my.wm = "qtile".
# The qtile config itself is a plain folder in dotfiles/qtile, only linked here.
{
  config,
  osConfig,
  lib,
  pkgs,
  ...
}:
{
  config = lib.mkIf (osConfig.my.wm == "qtile") {
    # Default look for this WM (home/rice/). Override with my.rice in hosts/<host>/default.nix
    my.rice.name = lib.mkDefault "ultraviolet";

    # Qtile config (plain python, not rewritten in Nix).
    # recursive = real folder with linked files, so rice.py can sit next to them.
    xdg.configFile."qtile" = {
      source = ../../dotfiles/qtile;
      recursive = true;
    };

    # Colours of the active rice for config.py / capslock_indicator.py (from home/rice/)
    xdg.configFile."qtile/rice.py".text =
      let
        p = config.my.rice.palette;
      in
      ''
        # Generated from home/rice/ (palette). Edit the rice, not this file.
        name = "${config.my.rice.name}"
        palette = {
        ${lib.concatStringsSep "\n" (lib.mapAttrsToList (k: v: "    \"${k}\": \"${v}\",") p)}
        }
      '';
    # Store files all have same mtime, so python cant tell when rice.py changes
    home.activation.clearQtilePycache = lib.hm.dag.entryAfter [ "linkGeneration" ] ''
      run rm -rf "$HOME/.config/qtile/__pycache__"
    '';

    # Rofi for qtile (its theme comes from the rice)
    programs.rofi = {
      enable = true;
      font = "JetBrainsMono Nerd Font ${toString osConfig.my.ui.fontSize.launcher}";

      extraConfig = {
        modi = "drun,run";
        show-icons = true;
        display-drun = "";
        drun-display-format = "{name}";
      };
    };

    # Kitty for qtile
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
  };
}

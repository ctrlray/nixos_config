# Home Manager side of Qtile. Active only when my.wm = "qtile".
# The qtile config itself is a plain folder in dotfiles/qtile, only linked here.
{
  osConfig,
  lib,
  pkgs,
  ...
}:
{
  config = lib.mkIf (osConfig.my.wm == "qtile") {
    # Qtile config (plain python, not rewritten in Nix)
    xdg.configFile."qtile".source = ../../dotfiles/qtile;

    # Neovim colors that match the qtile rice (other WMs use LazyVim's default)
    programs.lazyvim.plugins.colorscheme = builtins.readFile ../../dotfiles/nvim-themes/qtile/colorscheme.lua;

    # Rofi for qtile
    programs.rofi = {
      enable = true;
      font = "JetBrainsMono Nerd Font 20";
      theme = ./qtile/rofi-theme.rasi;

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

      font = {
        name = "JetBrainsMono Nerd Font";
        package = pkgs.nerd-fonts.jetbrains-mono;
        size = 18;
      };

      settings = {
        bold_font = "auto";

        window_padding_width = 12;
        background_opacity = 0.92;
        cursor_shape = "beam";
        cursor = "#c47bff";
        confirm_os_window_close = 0;
        enable_audio_bell = false;

        foreground = "#d4d4dc";
        background = "#0a0a0f";
        selection_foreground = "#0a0a0f";
        selection_background = "#a78bfa";

        # black
        color0 = "#14111f";
        color8 = "#4a4a5a";
        # red
        color1 = "#e11d48";
        color9 = "#fb7185";
        # green (violet tones keep the palette tight)
        color2 = "#c47bff";
        color10 = "#7c3aed";
        # yellow
        color3 = "#a78bfa";
        color11 = "#c4b5fd";
        # blue
        color4 = "#8067fb";
        color12 = "#c4b5fd";
        # magenta
        color5 = "#c084fc";
        color13 = "#d8b4fe";
        # cyan
        color6 = "#22d3ee";
        color14 = "#67e8f9";
        # white
        color7 = "#dcd5d4";
        color15 = "#ffffff";

        active_tab_foreground = "#0a0a0f";
        active_tab_background = "#7c3aed";
        inactive_tab_foreground = "#d4d4dc";
        inactive_tab_background = "#14111f";
      };
    };
  };
}

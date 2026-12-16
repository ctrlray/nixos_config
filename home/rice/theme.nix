# Applies the active palette (my.rice.palette) to every themed program.
# Programs are only *enabled* in the WM files and in hosts/<host>/home/; setting colours
# here for a program that is not enabled does nothing.
{
  config,
  osConfig,
  lib,
  ...
}:
let
  p = config.my.rice.palette;
  raw = c: lib.removePrefix "#" c;
  launcherText = p.launcherText or p.text;

  # Waybar metrics scale with the bar font (my.ui.fontSize.bar, hosts/<host>/default.nix):
  # `sc 14` = 14px at the desktop's 20px font, 11px at 16px. Same look, just smaller.
  fs = osConfig.my.ui.fontSize.bar;
  sc = n: toString (fs * n / 20);
in
{
  # --- Kitty: colours only. Font: home/wm/kitty.nix. Padding/opacity: the WM file ---
  programs.kitty.settings = {
    foreground = p.text;
    background = p.base;
    selection_foreground = p.base;
    selection_background = p.accent2;
    cursor = p.accent2;
    cursor_text_color = p.base;
    url_color = p.accent2;
    active_border_color = p.accent;
    inactive_border_color = p.dim;

    color0 = p.black;
    color1 = p.red;
    color2 = p.green;
    color3 = p.yellow;
    color4 = p.blue;
    color5 = p.magenta;
    color6 = p.cyan;
    color7 = p.white;
    color8 = p.brightBlack;
    color9 = p.brightRed;
    color10 = p.brightGreen;
    color11 = p.brightYellow;
    color12 = p.brightBlue;
    color13 = p.brightMagenta;
    color14 = p.brightCyan;
    color15 = p.brightWhite;

    active_tab_foreground = p.onAccent;
    active_tab_background = p.accent;
    inactive_tab_foreground = p.text;
    inactive_tab_background = p.surface;
  };

  # --- Fuzzel (wayland launcher) ---
  programs.fuzzel.settings.colors = {
    background = "${raw p.base}ee";
    text = "${raw p.text}ff";
    match = "${raw p.accent2}ff";
    selection = "${raw p.accent}ff";
    selection-text = "${raw p.onAccent}ff";
    border = "${raw p.accent}ff";
  };

  # --- Tofi (wayland launcher, sway): colours only. Font/layout stay in the WM file ---
  programs.tofi.settings = {
    text-color = launcherText;
    prompt-color = p.accent;
    placeholder-color = p.dim;
    input-color = launcherText;
    default-result-color = launcherText;
    selection-color = p.accent2;
    selection-match-color = p.accent;
    prompt-background = "#00000000";
    input-background = "#00000000";
    default-result-background = "#00000000";
    selection-background = p.surface;
    text-cursor-color = p.accent;
    background-color = p.base;
    border-color = p.deep;
  };

  # --- Rofi (x11 launcher): layout is the old qtile one, colours from the palette ---
  programs.rofi.theme = "rice";
  xdg.dataFile."rofi/themes/rice.rasi".text = ''
    * {
        bg:        ${p.base};
        bg-alt:    ${p.black};
        fg:        ${launcherText};
        fg-dim:    ${p.dim};
        accent:    ${p.accent};
        accent-lt: ${p.accent2};
        on-accent: ${p.onAccent};

        background-color: transparent;
        text-color:       @fg;
        margin:  0;
        padding: 0;
        spacing: 0;
    }

    window {
        location:         center;
        width:            560px;
        background-color: @bg;
        border:           2px;
        border-color:     @accent;
        border-radius:    12px;
    }

    mainbox {
        padding:  16px;
        spacing:  12px;
        children: [ inputbar, listview ];
    }

    inputbar {
        background-color: @bg-alt;
        text-color: @accent-lt;
        border-radius:    8px;
        padding:          12px 16px;
        spacing:          10px;
        children:         [ prompt, entry ];
    }

    prompt {
        text-color: @accent-lt;
    }

    entry {
        text-color:        @accent-lt;
        placeholder:       "Search...";
        placeholder-color: @fg-dim;
    }

    listview {
        lines:        8;
        columns:      1;
        fixed-height: true;
        scrollbar:    false;
        spacing:      4px;
        background-color: transparent;
    }

    element {
        padding:       10px 14px;
        spacing:       12px;
        border-radius: 8px;
    }

    element-icon {
        size:           24px;
        vertical-align: 0.5;
    }

    element-text {
        vertical-align: 0.5;
        text-color:     inherit;
    }

    element normal.normal,
    element alternate.normal,
    element normal.active,
    element alternate.active,
    element normal.urgent,
    element alternate.urgent {
        background-color: transparent;
        text-color:       @fg;
    }

    element selected.normal,
    element selected.active,
    element selected.urgent {
        background-color: @accent;
        text-color:       @on-accent;
    }
  '';

  # --- Waybar: look only. What is on the bar lives in home/bar/default.nix ---
  programs.waybar.style = ''
    @define-color bg ${p.bg};
    @define-color surface ${p.surface};
    @define-color deep ${p.deep};
    @define-color dim ${p.dim};
    @define-color text ${p.text};
    @define-color accent ${p.accent};
    @define-color accent2 ${p.accent2};
    @define-color on-accent ${p.onAccent};
    @define-color alert ${p.alert};
    @define-color caps-bg ${p.capsBg or p.alert};
    @define-color caps-text ${p.capsText or p.bg};
    @define-color warning ${p.warning or p.alert};
    @define-color critical ${p.critical or p.red};

    * {
      font-family: "JetBrainsMono Nerd Font";
      font-weight: bold;
      font-size: ${toString fs}px;
      min-height: 0;
      border: none;
      border-radius: 0;
    }

    window#waybar {
      background: alpha(@bg, 0.94);
      color: @text;
      border: 2px solid @surface;
      border-radius: 12px;
    }

    tooltip {
      background: @bg;
      border: 2px solid @accent;
      border-radius: 10px;
    }
    tooltip label { color: @text; }

    #workspaces { margin: 0 ${sc 6}px; }
    #workspaces button {
      margin: 4px 2px;
      padding: 0 ${sc 10}px;
      color: @text;
      background: transparent;
      border-radius: 8px;
      box-shadow: none;
      text-shadow: none;
    }
    #workspaces button:hover { background: @surface; }
    #workspaces button.empty { color: @dim; }
    #workspaces button.active,
    #workspaces button.focused { background: @accent; color: @on-accent; }
    #workspaces button.urgent { background: @alert; color: @bg; }
    #workspaces button.overview { background: @surface; color: @accent2; }

    #clock { color: @text; }

    /* Caps Lock warning: shape is shared by all rices, colours come from the
       palette (capsBg / capsText, default alert / bg). Hidden while Caps Lock is off. */
    #custom-capslock {
      margin: 4px ${sc 10}px 4px 0;
      padding: 0 ${sc 14}px;
      border-radius: 8px;
      background: @caps-bg;
      color: @caps-text;
    }

    #tray,
    #custom-nightlight,
    #custom-brightness,
    #wireplumber,
    #custom-gammastep,
    #pulseaudio,
    #battery,
    #cpu,
    #memory {
      margin: ${sc 7}px 0;
      padding: 0 ${sc 14}px;
      border-left: 2px solid @deep;
    }
    #custom-nightlight,
    #custom-brightness,
    #wireplumber,
    #custom-gammastep,
    #pulseaudio,
    #battery,
    #cpu,
    #memory { color: @accent2; }
    #wireplumber.muted,
    #pulseaudio.muted { color: @dim; }
    #battery.warning { color: @warning; }
    #battery.critical,
    #cpu.critical,
    #memory.critical { color: @critical; }
  '';

  # --- Neovim (LazyVim): see neovim.nix ---

  # --- Zathura ---
  programs.zathura.options = {
    default-bg = "${p.bg}d9";
    recolor-darkcolor = p.text;
    recolor-lightcolor = p.bg;
  };

  # --- gsimplecal calendar (GTK3) ---
  gtk.gtk3.extraCss = ''
    calendar {
      background-color: ${p.bg};
      color: ${p.text};
      border: 2px solid ${p.accent};
      border-radius: 6px;
      padding: 6px;
    }
    calendar:selected {
      background-color: ${p.accent};
      color: ${p.bg};
      border-radius: 4px;
    }
    calendar.header { color: ${p.accent2}; }
    calendar.highlight { color: ${p.accent2}; }
    calendar:indeterminate { color: ${p.dim}; }
    calendar button {
      background: ${p.surface};
      color: ${p.text};
      border: none;
    }
    calendar button:hover { background: ${p.deep}; }
  '';
}

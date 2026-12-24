# pwdcp: copy the current directory's path to the clipboard (Wayland and X11)
{ pkgs, ... }:

{
  environment.systemPackages = [
    (pkgs.writeShellApplication {
      name = "pwdcp";
      runtimeInputs = [
        pkgs.wl-clipboard
        pkgs.xclip
      ];
      text = ''
        if [ -n "''${WAYLAND_DISPLAY:-}" ]; then
          printf '%s' "$PWD" | wl-copy
        else
          printf '%s' "$PWD" | xclip -selection clipboard
        fi
      '';
    })
  ];
}

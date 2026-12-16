# Laptop-only lines for the window managers: NetworkManager tray applet and the brightness keys.
# They are written for BOTH mango and sway (only the active one is used), so switching
# my.wm keeps them working. `brightness` is the script from home/bar/default.nix; it also
# refreshes the bar. The programs themselves are installed in hosts/laptop/system-software/.
{ ... }:

{
  my.mango.extraConfig = ''
    exec_once=nm-applet --indicator
    bind=None,XF86MonBrightnessUp,spawn,brightness up
    bind=None,XF86MonBrightnessDown,spawn,brightness down
  '';

  my.sway.extraConfig = ''
    exec nm-applet --indicator
    bindsym --locked XF86MonBrightnessUp exec brightness up
    bindsym --locked XF86MonBrightnessDown exec brightness down
  '';
}

{ config, pkgs, ... }:

{
home.packages = [ pkgs.gsimplecal ];

xdg.configFile."gsimplecal/config".text = ''
  show_calendar = 1
  show_timezones = 0
  mark_today = 1
  show_week_numbers = 1
  close_on_unfocus = 1
  mainwindow_decorated = 0
  mainwindow_keep_above = 1
  mainwindow_position = mouse
  mainwindow_yoffset = 0
'';

# Calendar colours (gtk3 css): home/rice/theme.nix
}

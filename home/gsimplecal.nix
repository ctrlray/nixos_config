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

gtk.gtk3.extraCss = ''
  calendar {
    background-color: #171325;
    color: #e6e6ef;
    border: 2px solid #8b5cf6;
    border-radius: 6px;
    padding: 6px;
  }
  calendar:selected {
    background-color: #8b5cf6;
    color: #171325;
    border-radius: 4px;
  }
  calendar.header { color: #c4b5fd; }
  calendar.highlight { color: #c4b5fd; }
  calendar:indeterminate { color: #6f6788; }
  calendar button {
    background: #221b38;
    color: #e6e6ef;
    border: none;
  }
  calendar button:hover { background: #6d28d9; }
'';
}

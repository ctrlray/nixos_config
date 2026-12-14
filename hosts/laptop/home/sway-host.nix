# Sway lines that only make sense on the laptop. They go into
# ~/.config/sway/config.d/50-laptop.conf, which home/wm/sway/config includes.
# (Used programs are installed in hosts/laptop/system-software/.)
{ osConfig, lib, ... }:

{
  config = lib.mkIf (osConfig.my.wm == "sway") {
    xdg.configFile."sway/config.d/50-laptop.conf".text = ''
      # Mouse
      input "1133:49284:Logitech_G203_Prodigy_Gaming_Mouse" {
          accel_profile "flat"
      }

      # NetworkManager applet
      exec nm-applet --indicator

      # Brightness keys (the bar's brightness module listens to signal 8)
      bindsym XF86MonBrightnessUp exec brightnessctl set +10% && pkill -RTMIN+8 waybar
      bindsym XF86MonBrightnessDown exec brightnessctl set 10%- && pkill -RTMIN+8 waybar
    '';
  };
}

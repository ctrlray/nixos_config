# Generates ~/.config/sway/config.d/50-laptop.conf, which home/wm/sway/config includes.
{ osConfig, lib, ... }:

{
  config = lib.mkIf (osConfig.my.wm == "sway") {
    xdg.configFile."sway/config.d/50-laptop.conf".text = ''
      input type:pointer {
          accel_profile "flat"
          pointer_accel 0
      }
    '';
  };
}

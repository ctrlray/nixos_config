{
  config,
  lib,
  pkgs,
  ...
}:
{
  config = lib.mkIf (config.my.wm == "qtile") {
    services.xserver.enable = true;
    services.xserver.windowManager.qtile.enable = true;
    environment.systemPackages = with pkgs; [ rofi ];
  };
}

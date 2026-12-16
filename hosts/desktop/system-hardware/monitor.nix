# External monitor brightness over DDC (the bar's brightness module, home/bar/).
# The user also needs the "i2c" group (hosts/desktop/default.nix).
{ pkgs, ... }:

{
  hardware.i2c.enable = true;
  environment.systemPackages = [ pkgs.ddcutil ];
}

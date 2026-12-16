# Laptop-only hardware. (Sound, keyboard, mouse, bluetooth and printer are shared: hosts/common/hardware.nix)
{ ... }:

{
  imports = [
    ./bluetooth.nix
  ];

  # Kept from the old laptop config
  services.xserver.enable = true;
}

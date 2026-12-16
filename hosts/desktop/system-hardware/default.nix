# Desktop-only hardware. (Sound, keyboard, mouse, bluetooth and printer are shared: hosts/common/hardware.nix)
{ ... }:

{
  imports = [
    ./gpu.nix
    ./monitor.nix
  ];
}

# Bluetooth itself is enabled in hosts/common/hardware.nix; this only changes the laptop's behaviour.
{ ... }:

{
  hardware.bluetooth.powerOnBoot = false;
}

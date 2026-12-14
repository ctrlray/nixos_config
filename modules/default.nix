# Shared NixOS modules: switches and mechanisms, no per-machine package lists.
{ ... }:

{
  imports = [
    ./wm
    ./ohm-vpn.nix
  ];
}

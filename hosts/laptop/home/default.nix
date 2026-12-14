# Home Manager config of the laptop.
# Shared pieces: ../../../home/rice (colour schemes) and ../../../home/wm (window managers).
# The window manager itself (sway, tofi, kitty) is set up in home/wm/sway.nix; this folder
# only has what belongs to this machine.
{ ... }:

{
  imports = [
    ../../../home/rice
    ../../../home/wm
    ./cursor.nix
    ./waybar.nix
    ./sway-host.nix
  ];

  # Stays at the release this laptop was installed with. Never change it.
  home.stateVersion = "24.05";
}

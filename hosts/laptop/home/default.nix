# Home Manager config of the laptop: only what is specific to this machine.
# Everything shared with the desktop (rice, window managers, bar, programs) is in ../../../home.
{ ... }:

{
  imports = [
    ../../../home
    ./session.nix
  ];

  # Stays at the release this laptop was installed with. Never change it.
  home.stateVersion = "24.05";

  # Bar: laptop screen backlight instead of the DDC monitor, plus the battery
  my.bar.brightness = "backlight";
  my.bar.extraRight = [ "battery" ];
}

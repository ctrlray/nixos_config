# Home Manager config of the desktop: only what is specific to this machine.
# Everything shared with the laptop (rice, window managers, bar, programs) is in ../../../home.
{ ... }:

{
  imports = [
    ../../../home
    ./ssh-agent.nix
  ];

  home.stateVersion = "26.05"; # set to your install-time release and never change it

  # Bar brightness: external monitor over DDC (these are also the defaults)
  my.bar.brightness = "ddc";
  my.bar.ddcBus = 12; # ddcutil detect
}

# Home Manager config of the desktop.
# Shared pieces: ../../../home/rice (colour schemes) and ../../../home/wm (window managers).
{ pkgs, ... }:

{
  imports = [
    ../../../home/rice
    ../../../home/wm
    ./mouse-cursors
    ./waybar.nix
    ./keepassxc.nix
    ./dark-theme.nix
    ./gsimplecal.nix
    ./ssh-agent.nix
    ./mpv.nix
    ./neovim.nix
    ./fastfetch.nix
    ./fish.nix
    ./zathura.nix
    ./sway-host.nix
  ];

  home.stateVersion = "26.05"; # set to your install-time release and never change it

  programs.git.enable = true;

}

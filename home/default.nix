{ pkgs, ... }:

{
  imports = [
    ./mouse-cursors
    ./rice
    ./wm
    ./keepassxc.nix
    ./dark-theme.nix
    ./gsimplecal.nix
    ./ssh-agent.nix
    ./mpv.nix
    ./neovim.nix
    ./fastfetch.nix
    ./fish.nix
    ./zathura.nix
  ];

  home.stateVersion = "26.05"; # set to your install-time release and never change it

  programs.git.enable = true;

}

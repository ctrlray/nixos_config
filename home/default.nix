{ pkgs, ... }:

{
  imports = [
    ./mouse-cursors
    ./wm
    ./keepassxc.nix
    ./dark-theme.nix
    ./gsimplecal.nix
    ./ssh-agent.nix
    ./mpv.nix
    ./neovim.nix
    ./fish.nix
    ./zathura.nix
    ./kitty.nix
    ./rofi.nix
  ];

  home.stateVersion = "26.05"; # set to your install-time release and never change it

  programs.git.enable = true;

}

# User programs that BOTH machines get (Home Manager). One file per program.
# Only for one machine? Put it in hosts/<host>/home/ instead.
{
  imports = [
    ./cursor.nix
    ./dark-theme.nix
    ./fish.nix
    ./gsimplecal.nix
    ./keepassxc.nix
    ./mpv.nix
    ./neovim.nix
    ./zathura.nix
    ./chromium.nix
    ./default-apps.nix
  ];
}

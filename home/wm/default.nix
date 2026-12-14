# One file per window manager. The bar is not here: it differs per machine,
# see hosts/<host>/home/waybar.nix.
{
  imports = [
    ./qtile.nix
    ./mango.nix
    ./sway.nix
    ./kitty.nix
    ./wallpaper.nix
  ];
}

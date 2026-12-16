# One file per window manager. The bar is not here: it is shared by all of them,
# see home/bar/default.nix.
{
  imports = [
    ./qtile.nix
    ./mango.nix
    ./sway.nix
    ./kitty.nix
    ./wallpaper.nix
  ];
}

{ lib, ... }:
{
  imports = [
    ./qtile.nix
    ./mango.nix
  ];

  options.my.wm = lib.mkOption {
    type = lib.types.enum [
      "qtile"
      "mango"
    ];
    default = "qtile";
  };
}

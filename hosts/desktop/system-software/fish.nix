{ config, pkgs, ... }:

{
programs.fish.enable = true;
users.users.eray.shell = pkgs.fish;
}
